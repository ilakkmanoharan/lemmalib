"""Explicit opt-in Comparator execution in an already isolated environment.

No sandbox is created by this program. Do not run it on a credentialed host.
A Comparator exit of zero is evidence of replay process success only.
"""
from __future__ import annotations
import argparse, hashlib, json, pathlib, subprocess, time, shutil, sys
from audit import preflight

def run_command(cmd,cwd,output,timeout):
    started=time.monotonic()
    with output.open("xb") as stream:
        try:
            p=subprocess.run(cmd,cwd=cwd,stdout=stream,stderr=subprocess.STDOUT,timeout=timeout,check=False)
            code=p.returncode
        except subprocess.TimeoutExpired:
            code=None
    return {"argv":cmd,"exit_code":code,"timed_out":code is None,
            "seconds":round(time.monotonic()-started,3),
            "log":output.name,"sha256":hashlib.sha256(output.read_bytes()).hexdigest()}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("checkout",type=pathlib.Path)
    p.add_argument("--output-dir",type=pathlib.Path,required=True)
    p.add_argument("--timeout",type=int,default=7200)
    p.add_argument("--isolated-environment-confirmed",action="store_true",required=True)
    args=p.parse_args()
    root=args.checkout.resolve()
    out=args.output_dir.resolve()
    if out==root or root in out.parents:
        p.error("output directory must be outside candidate checkout")
    if args.timeout<1:p.error("timeout must be positive")
    report=preflight(root)
    out.mkdir(parents=True,exist_ok=False)
    report["status"]="replay_started"
    report["independent_kernel_verified"]=False
    report["command_records"]=[]
    report["tool_paths"]={name:shutil.which(name) for name in ("lake","lean","comparator","landrun","lean4export")}
    report_path=out/"report.json"
    def save():report_path.write_text(json.dumps(report,indent=2)+"\n")
    save()
    if any(v is None for v in report["tool_paths"].values()):
        report["status"]="infrastructure_blocked";save();return 2
    steps=[(["lake","env","lean","--version"],"lean-version.log",60),
           (["lake","env","comparator","ComparatorChallenges/BSD.json"],"comparator.log",args.timeout)]
    try:
        for cmd,name,limit in steps:
            entry=run_command(cmd,root/"lean",out/name,limit)
            report["command_records"].append(entry)
            if entry["exit_code"]!=0:
                report["status"]="comparator_process_failed" if name=="comparator.log" else "infrastructure_blocked"
                save();return 1
            save()
        # Reject changed tracked artifacts even after the run. No inferred theorem or axiom verdict.
        preflight(root)
        report["status"]="comparator_process_succeeded_needs_log_review"
        save()
        return 0
    except (ValueError,OSError,subprocess.CalledProcessError) as exc:
        report["status"]="replay_error";report["error"]=str(exc);save()
        return 1

if __name__=="__main__":sys.exit(main())
