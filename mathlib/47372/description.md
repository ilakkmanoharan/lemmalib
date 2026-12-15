Add `Int.modEq_pow_iff_iterate_modEq` for a nonzero integer modulus `m`. If the map scales differences within a residue class by a multiplier coprime to `m` and divides by `m`, agreement of the first `n` orbit residues modulo `m` is equivalent to congruence of the starting states modulo `m^n`. The proof uses the coprimality cancellation step for one iterate and then inducts on the length of the residue word. The audits recover both the generalized repeated-residue result and its shortcut Collatz parity specialization. [Earlier binary result, Left to Solve #251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) · [Generalized original source](https://github.com/ilakkmanoharan/open-math-agents/pull/7) · [Bernstein and Lagarias on classical parity coding](https://doi.org/10.4153/CJM-1996-060-x)

[Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues)

---

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Mathlib.Dynamics.ResidueWord` with Lean 4.37.0-rc2 and checked both exact specializations with warnings treated as errors. The kernel report is `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex inspected the existing Mathlib API, wrote the generalized module and companion audits, ran the Codespaces checks, and drafted this description. I reviewed the statement and proof.