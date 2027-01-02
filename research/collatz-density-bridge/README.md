# Finite-count bridges for Collatz predecessor density

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 16, 2026. OpenAI Codex assisted with source comparison, Lean formalization, and drafting.

The original target asks whether every positive natural number reaches 1 under the ordinary Collatz map, using any nonnegative number of steps. The map halves even inputs and sends odd inputs to `3*n + 1`. The zero-step witness covers the seed 1. The seed 0 is outside the target and remains fixed. [Pinned Formal Conjectures statement](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/CollatzConjecture.lean#L44-L55)

## Formalization

- [`DensityBridge.lean`](DensityBridge.lean) contains `exists_nat_multiplier`, which converts a real lower bound `c * X ≤ count X` with `c > 0` into `X ≤ d * count X` for some positive natural `d`. The proof chooses `d > 1/c`. `count_positive_eq_hitCount` equates Mazur’s positive-start count with the registered count because 0 cannot reach a positive target. `all_cutoffs_of_real_density` and `dyadic_cutoffs_of_all_cutoffs` transfer the bound to arbitrary large cutoffs and to dyadic cutoffs for targets congruent to 5 modulo 6.
- [`OddCount.lean`](OddCount.lean) contains `card_filter_odd_le_card_filter_odd_index`, which injects each counted odd seed `n` into its index `n / 2`. `eventually_le_mul_of_floor_le` converts an eventual floor lower bound into an eventual integer-multiplier bound. `odd_index_density_of_bounded_odd_count` combines those lemmas and drops the time cap and auxiliary predicate after retaining ordinary reachability.
- [`ExactTargets.lean`](ExactTargets.lean) concludes the exact merged declarations `R3.H2` and `R3.H2.R1.H3` in `registered_predecessor_density` and `registered_dyadic_density`, with `RealPredecessorDensity` as their hypothesis. `mod_two_step_eq_collatzStep` identifies Lau’s parity-test map with the registered map. `registered_odd_index_density` derives `R3.H2.R2.H2` for targets congruent to 13 modulo 24 under `BoundedOddDensity`. The external density statements are explicit hypotheses in these Lean files. [Registered reduction R3](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture#reductions) · [Dyadic target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3) · [Odd-index target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H2.R2.H2)

## Prior work and remaining hypothesis

Lech Mazur’s `CollatzPredecessorDensity.predecessors_positive_lower_density` supplies the mathematical content of `RealPredecessorDensity`. It gives a positive real lower density of distinct positive starts below every sufficiently large cutoff that reach a fixed positive target not divisible by 3. The merged R3 reduction already credits Mazur for this theorem. ProofAtlas records the source revision `c290ac229b379d2b51026d3e86140496870d6f39`, Lean `v4.30.0-rc2`, and kernel dependencies `propext`, `Classical.choice`, and `Quot.sound`. [ProofAtlas statement and definitions](https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html) · [Pinned evidence manifest](https://www.proofatlas.ai/sources/positive-lower-density-collatz-predecessors/commits/c290ac229b379d2b51026d3e86140496870d6f39/artifact.collatz.predecessors_positive_lower_density.v001.evidence.json)

Kenny Lau’s generalized theorem, formalized by Axiom Math, gives a lower bound for the count of odd starts that reach a prescribed target with both ordinary and accelerated time bounds. The Left to Solve desk already reported `R3.H2` solved elsewhere and cited revision `3a38bfbb70379e051b51155def1423846fab3a90`. Palomar verified that revision’s rational lower bound for cutoffs above a target-dependent threshold. The separately replayed revision `c2e1f71e5ac8f54292d633cda70d23853c4e2c42` states a real-coefficient floor lower bound at every natural cutoff. In both versions, `¬ 3 ∣ a` implies `0 < a`, the density coefficient is positive, and the accelerated reachability clause supplies the bridge’s auxiliary predicate. The rational version implies its floor version above its threshold. The bridge states these inputs as hypotheses in the Left to Solve environment. [Lau’s preprint](https://hexagonmath.org/2610.00249v2) · [Palomar-verified rational version](https://github.com/AxiomMath/CollatzPositiveDensity/blob/3a38bfbb70379e051b51155def1423846fab3a90/Challenge/Basic.lean#L80-L89) · [Palomar verification](https://palomar-registry.org/entry.html?id=PALOMAR-2026-10-15-000013&version=1) · [Real-coefficient floor version](https://github.com/AxiomMath/CollatzPositiveDensity/blob/c2e1f71e5ac8f54292d633cda70d23853c4e2c42/Challenge/Basic.lean#L55-L79)

The open `R3.H1` asks for arbitrarily large cutoffs at which almost every start reaches a common positive target, which may depend on the cutoff and the required proportion. `registered_near_universal_iff_collatz` proves that, given `RealPredecessorDensity`, `R3.H1` is equivalent to the original Collatz target. The forward direction invokes the merged R3 implication. In the reverse direction, choose target 1 and a cutoff greater than the reciprocal-bound parameter. At most one seed below the cutoff can miss 1, namely 0. The original conjecture remains open. [Remaining registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1)

## Reproduction

The [axiom report](AXIOMS.txt) records the passing selective-import replay. It retains the merged reduction bodies and pinned Collatz definition and writes the original target's type explicitly. Run from this directory in GitHub Codespaces with the prepared Formal Conjectures and Left to Solve checkouts. Omit `--selective` to compile the original imported modules separately.

```bash
bash verify.sh /path/to/formal-conjectures /path/to/open-math-agents --selective
```
