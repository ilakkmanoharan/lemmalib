# OEIS A374464 H3 via Tau Ceti’s primitive-divisor theorem

**Ilakkuvaselvi Manoharan**, Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416). The exact statement is hypothesis H3 of Manoharan’s reduction. Bang–Zsigmondy supplies the mathematical input. The separate Left to Solve proof in #298592 credits the adaptation by its contributors. [Original reduction #188764](https://github.com/lefttosolve2/open-math-agents/pull/188764) · [Tau Ceti roadmap #6541](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6541) · [Existing exact Left to Solve batch #298592](https://github.com/lefttosolve2/open-math-agents/pull/298592)

The exact focused build of `TauCeti.NumberTheory.PrimitivePrimeDivisors.PrimePowerDivisorSum` completed 6,070 jobs in GitHub Codespaces. The kernel axiom audit for `TauCeti.exists_odd_prime_dvd_sigma_prime_pow_ge` returned `[propext, Classical.choice, Quot.sound]`. The source file SHA-256 is `2eb3343b9a12a7d202c9dbbb91aed1299e078a182a4432c5f30360ff53ec290c`. Pins were Tau Ceti `c3634970602cfda496efbee292a0eebe0784534c`, Mathlib `a7bad5ae42e320dcf36ebf887120108d5239c727`, and Lean 4.37.0-rc2 at `97c12b4b3a30da846df0acb6ea9bedffa21428ea`.

```sh
lake build +TauCeti.NumberTheory.PrimitivePrimeDivisors.PrimePowerDivisorSum
lake env lean Audit.lean
```

The audit file imports the module and prints the theorem’s axioms. OpenAI Codex assisted with the formalization and replay. This library file is staged for submission after the roadmap amendment is approved.
