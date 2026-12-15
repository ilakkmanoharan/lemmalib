# Arbitrarily long plateaus of a surviving Collatz residue representative

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 15, 2026. This packet extracts the checked finite plateau theorem from version 3 of *The Backward Collatz Fractal and the Problem of Descent* and replays it in the Left to Solve dependency environment. [Preprint](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Pinned published proof](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/ResidueDescent.lean#L185)

## Exact result

Write (T(n)=n/2) for even (n) and (T(n)=(3n+1)/2) for odd (n). For every natural (mge1), take (n=2^{2m}-1). At every depth (2mle dle3m), (n) is the least positive member of its congruence class modulo (2^d), and (T^k(n)ge n) for every (kle d). Thus the same seed remains the least surviving representative throughout (m+1) consecutive depths. This is a statement about the class containing that seed.

The first (2m) shortcut inputs are odd. For (kle2m) the iterate is (3^k 2^{2m-k}-1), which is at least (n). At time (2m) it is (3^{2m}-1). Each subsequent shortcut step outputs at least half its input. Since (2^m(2^{2m}-1)le3^{2m}-1), the next (m) shortcut steps do not fall below (n). At depth (dge2m) the seed is positive and less than (2^d), so its remainder is itself.

## Checked scope and open claims

[Plateau.lean](Plateau.lean) retains the published statements and proofs of `ResidueDescent.plateauNoDescent`, `plateauRepresentative`, and `plateauSurvives`, along with their dependencies. GitHub Codespaces checked each declaration in Lean 4.33.1. Each reports `[propext, Quot.sound]`. [Toolchain, source hash, and axiom report](AXIOMS.txt)

The finite theorem shows that arbitrary refinement depth can be needed before the least representative changes. Whether any start above 1 survives at every depth remains open. This is supporting research for the classical programme. The earlier affine-cutoff PR studies odd-to-odd valuation words and cites the shortcut plateau as antecedent work. [Left to Solve classical Collatz target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Related Left to Solve PR #278103](https://github.com/lefttosolve2/open-math-agents/pull/278103)

The parity-word approach follows classical stopping-time work. [Terras](https://doi.org/10.4064/aa-30-3-241-252) · [Lagarias](https://doi.org/10.2307/2322189)

OpenAI Codex assisted with the original formalization and with preparing this split. The contributor confirmed she can explain the submitted proofs.
