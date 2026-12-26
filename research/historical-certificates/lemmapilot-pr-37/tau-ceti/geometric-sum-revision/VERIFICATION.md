# Generalized geometric-sum and prime-power divisor-sum proof

**Ilakkuvaselvi Manoharan**, Independent Researcher, Naperville, Illinois, USA. OpenAI Codex assisted with the Lean formalization and verification. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · [Roadmap PR #6541](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6541) · [Roadmap review](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6541#issuecomment-7755900320)

GitHub Codespaces compiled the one-file module at Tau Ceti `9344511afb6d204327e2433f80dda28741d554a7`, Mathlib `a7bad5ae42e320dcf36ebf887120108d5239c727`, and Lean 4.37.0-rc2 (`97c12b4b3a30da846df0acb6ea9bedffa21428ea`). The focused build completed all 6,070 jobs. The separate audit checked the general statement at composite base `4`, the sigma bound at `(q, a) = (2, 5)`, and the original odd-prime H3 specialization.

To reproduce in Codespaces, place `PrimePowerDivisorSum.lean` at `TauCeti/NumberTheory/PrimitivePrimeDivisors/PrimePowerDivisorSum.lean` and keep the separate check file at the project root.

```sh
lake build +TauCeti.NumberTheory.PrimitivePrimeDivisors.PrimePowerDivisorSum
lake env lean -DautoImplicit=false -DrelaxedAutoImplicit=false -DwarningAsError=true AuditPrimePowerDivisorSum.lean
```

```text
'TauCeti.exists_prime_orderOf_eq_and_dvd_geom_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'TauCeti.exists_odd_prime_dvd_sigma_prime_pow_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
```

- `PrimePowerDivisorSum.lean` SHA-256 `93ba80768cea922cdb451fa219da2c62f1f75e824f4900a39786c5ea50b69adf`
- `AuditPrimePowerDivisorSum.lean` SHA-256 `54ede059b2cfee4fc4246d2fb0907843dea86d886f86dd1deef245fed5eebfa8`
