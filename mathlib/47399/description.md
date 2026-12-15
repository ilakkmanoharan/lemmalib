Add the finite plateau results for the shortcut Collatz map. For every `m ≥ 1` and `2*m ≤ d ≤ 3*m`, the seed `n = 2^(2*m) - 1` is greater than 1, is the least positive representative of its class modulo `2^d`, and satisfies `n ≤ shortcut^[k] n` for every `k ≤ d`.

The proof evaluates the first `2*m` odd steps. A later shortcut step reduces a positive input by at most a factor of two, and the power comparison gives the remaining `m` steps of the bound. The port uses `Function.iterate` for the orbit and preserves all three finite plateau statements. [Original preprint](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Left to Solve research-fork PR #12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) · [Pinned source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean)

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built the new Archive module and replayed the exact original recurrence presentation by importing it on Mathlib `bbe0293c6cf7eabb60e77dc00eca90bfa2983483` with Lean 4.37.0-rc2 and warnings treated as errors. The three Archive declarations and the replay report `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex assisted with the original formalization, adapted it to Archive, wrote and ran the strict replay, and drafted this description.
