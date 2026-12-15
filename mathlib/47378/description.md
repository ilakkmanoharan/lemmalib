The lemma `isLeast_iInter_iff_of_directed` characterizes a chosen least element of a member of a downward-directed family as least in the intersection if it bounds all the selected minima from above. The order-dual statement gives the corresponding greatest-element criterion.

From the contributor's proof review: “\(m_{i_0} \leq m_j\), because \(m_{i_0}\) is the least element of \(S_{i_0}\) and \(m_j \in S_{i_0}\).” Directedness provides a member of both sets, and applying the least-element comparison in both directions identifies the minima. The natural-number specialization recovers the survivor-minimum stabilization criterion and leaves exclusion of common survivors open. [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [The Arithmetic Geometry of Collatz Dynamics](https://sci-layer.vercel.app/articles/arithmetic-geometry-collatz-dynamics) · [Source foundations PR](https://github.com/ilakkmanoharan/open-math-agents/pull/8)

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Mathlib.Order.Bounds.Basic` with Lean 4.37.0-rc2 and checked the natural-number specialization. Both new library declarations are axiom-free.

AI disclosure. OpenAI Codex reviewed Mathlib's order API, wrote the generalized Lean proof and replay audit, ran the Codespaces checks, and drafted this description. The contributor reviewed the proof and supplied the quoted explanation.
