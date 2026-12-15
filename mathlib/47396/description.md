Add `SimpleGraph.exists_infinite_isIndepSet_subset_of_finite_neighborSet`. Every infinite vertex set of a simple graph with finite neighborhoods contains an infinite independent subset.

The proof keeps a finite history. At each step the history and the union of its neighborhoods are finite, so there is another vertex in the given infinite set outside that union. The chosen vertices are distinct and pairwise nonadjacent. This generalizes the finite-history branch of Ilakkuvaselvi Manoharan’s accepted shortening of the Erdős 590 proof on `ℕ`. [Left to Solve PR #245894](https://github.com/lefttosolve2/open-math-agents/pull/245894) records the original proof by @TheWaler and the independent-set construction shortened by @ilakkmanoharan.

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built the edited `SimpleGraph.Clique` module and checked the extracted theorem with warnings treated as errors on Mathlib `bbe0293c6cf7eabb60e77dc00eca90bfa2983483` and Lean 4.37.0-rc2. The theorem reports `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex searched the existing API, adapted the finite-history proof to arbitrary vertex types, ran the Codespaces checks, and drafted this description.
