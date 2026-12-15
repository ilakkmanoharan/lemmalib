Added declarations

- `AddCircle.exists_le_norm_pow_nsmul_of_le`
- `AddCircle.exists_le_norm_pow_nsmul`

---

<details>
<summary>AI-assisted proof notes, source, and verification</summary>

The bounded statement gives an index `j ≤ k` where the orbit under multiplication by `b` reaches distance `r` from zero, assuming `b^k * ‖x‖ ≥ r` and `(b + 1) * r ≤ p` on the circle of period `p`. The eventual statement applies when `x ≠ 0` and `b > 1`.

If both consecutive points are within distance `r` of zero, their nearest lifts differ after multiplication by an integer multiple of `p` with absolute value less than `p`. That multiple is zero, so the norm grows by exactly `b`. The proof iterates this equality and applies the Archimedean property for the eventual statement.

The specialization to period one recovers the original bounded and eventual orbit-escape statements from [the Lonely Runner research record](https://github.com/lefttosolve2/open-math-agents/pull/251064) and its [pinned Lean source](https://github.com/ilakkmanoharan/LemmaPilot/blob/a4daf1af8da223eb0f934430f53766034dc8eff5/activity/lonely-runner/orbit_escape.lean). For classical context, see [Will Merry, *Sixty Lectures of Dynamical Systems*, lecture 9](https://www2.math.ethz.ch/will-merry/files/Merry%20-%20Sixty%20Lectures%20of%20Dynamical%20Systems%20%282020%29.pdf#page=64).

GitHub Codespaces built `Mathlib.Analysis.Normed.Group.AddCircle` at Mathlib `bbe0293c6cf7eabb60e77dc00eca90bfa2983483` with Lean `4.37.0-rc2`. A separate strict replay recovered both exact research statements. The four declarations report `propext`, `Classical.choice`, and `Quot.sound`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

🤖 OpenAI Codex searched for overlapping results, adapted the Lean source, ran the Codespaces checks, and drafted this section.

</details>
