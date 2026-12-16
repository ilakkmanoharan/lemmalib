# SAT catalogue and independent replay

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The December 14, 2026 replay in GitHub Codespaces checked 31 modules, 616 named theorems and 17 examples with Lean 4.33.1 at trust level zero. The kernel audit covered 1,831 theorem constants, including generated helpers. It reported subsets of `propext`, `Classical.choice`, and `Quot.sound`. [Pinned original source tree](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay)

Run the independent replay from this directory in GitHub Codespaces.

```sh
audit=$(mktemp)
LEMMAPILOT_AUDIT_INVENTORY="$audit" sh check.sh
python3 catalogue.py "$audit" --check
```

The [verified results](VERIFIED-RESULTS.md) give checked statements, the [source inventory](pinned-source-files.json) records public Git blobs, and the [archived axiom report](audit/lean-4.33.1-axioms.tsv) lists kernel dependencies by theorem. The proof-complexity, exact caching, and finite family results are scoped to their stated models. P versus NP remains open. [Research synthesis](https://sci-layer.vercel.app/articles/lemmapilot-p-versus-np-research) · [Left to Solve #251062](https://github.com/lefttosolve2/open-math-agents/pull/251062) · [LemmaPilot #2, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/2) · [Formal Papers #53](https://github.com/google-deepmind/formal-papers-2026/pull/53)
