# H13T-E exact scoped Lean archive

Canonical parent: https://github.com/ilakkmanoharan/YangMillsResearch/pull/108, source head 6066e96a19ff6a7a3c578d02c7b2c5a399ddcea0. Preprint: https://sci-layer.vercel.app/articles/ym-w6-d1-r3-h13t-e-common-mass-obstruction. Exact kernel job: https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52685819640/job/163050555279.

Three formal declarations: finite weighted witness union bound (explicit cover premise), scalar deletion monotonicity implication, scalar parity split. The graph topology, sphere moments, physical likelihood and continuum statements are not Lean-verified. The parent paper is archived as provenance, not a new publication. No upstream acceptance or merge claimed.

## Reproduce the original finite regression

From the repository root run:

```sh
cd research/yang-mills-w6-d1/h13t-e-scoped
python3 experiments/check.py > /tmp/h13te-check.json
cmp /tmp/h13te-check.json evidence/check.json
sha256sum -c SHA256SUMS
```

The script and original JSON are exact copies from canonical YangMillsResearch commit `6066e96a19ff6a7a3c578d02c7b2c5a399ddcea0`. The receipt covers 1,536 topology cases, 80 discrete exact deletion checks and 9,216 Q8 assignments (not SU(2) Haar samples or a physics proof). For the Lean toolchain, consult the exact pinned original kernel receipt. The original paper is unchanged.
