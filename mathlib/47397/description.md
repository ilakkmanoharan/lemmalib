Add `Nat.exists_le_in_final_window_of_bounded_descent`. Consider a finite interval of a natural-number-indexed trace valued in a preorder. If each index before the final window admits a bounded forward step with value no higher than its current value, the final window contains a point with value at most the starting value.

The proof chooses the greatest index in the interval whose value is at most the starting value. A forward step would give a larger qualifying index, so the greatest qualifying index lies in the final window. An arbitrary starting index and weakly decreasing steps are allowed.

The specialization to starting index zero and strictly decreasing steps recovers the finite trace lemma for Manoharan’s fixed-horizon obstruction. [Left to Solve research #278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) · [Pinned Lean source](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research/collatz-log-potential-fixed-horizon/Formal/FixedHorizon.lean) · [Research preprint](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates)

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built the modified `Mathlib.Order.Nat` module and checked the exact specialization importing that module, with warnings treated as errors, on Mathlib `bbe0293c6cf7eabb60e77dc00eca90bfa2983483` and Lean 4.37.0-rc2. Both declarations report `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex searched the existing API, wrote the generic proof and its replay, ran the Codespaces checks, and drafted this description.
