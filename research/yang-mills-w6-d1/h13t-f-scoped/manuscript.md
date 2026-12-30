# W6-D1.R3.H13T-F: Neutral-first disintegration and winding-bit likelihood budgets

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416

AI-assisted derivation and exposition. Research candidate, not peer reviewed. 30 December 2026 UTC.

## Abstract

An exact finite-lattice center-twist orbit disintegration removes the conditional likelihood cost of all neutral local observations and the full neutral residual, leaving a discrete winding-sector posterior. We derive the remaining bitwise odds and inverse moments, isolate a sufficient uniform orbit comparison, and show by an explicit rare-fiber probability example why global inverse moments alone do not establish conditional control. The result narrows the Wilson weak-coupling objective; it does not solve it.

## Setting and prior work

Use the positive stationary Wilson endpoint transfer flow Q_0 on the finite SU(2) spatial gauge quotient of H13T. A finite group G of rank r of spatial flat center twists acts on the second endpoint; Q_g is its translated flow and M its uniform mixture. The original W6-D1 compares conditional likelihoods for local reveals and a final residual. H13T-A controls a coarse endpoint order conditionally; H13T-D/E examine winding screens and closed-surface geometry. The issue here is whether an actual finer common history can be chosen without losing the full endpoint. Center transformations and conditional expectation are standard background; the explicit neutral-first budget and diagnostic obstruction are the contribution within this research program, not a claim of literature-wide novelty.

## R1.H1: exact neutral fiber and residual

Select r coordinate winding characters forming a dual basis for G. Nonzero traced winding holonomies define a measurable label T(Y) in G (trace-zero sets are Haar-null by integrating one link of each loop). With Y*=R_{T(Y)}Y, set B=(X,Y*). Then (B,T) is invertible almost everywhere on the endpoint quotient, under all Q_g and M, with inverse (X,R_TY*). Twists fix B and translate T. Any neutral block with all cycles of trivial seam character sees a center coboundary, hence a gauge transformation, so local invariant observations factor through B. Reveal X and such observations, then all remaining B; the conditional likelihood increments are exactly one. The final residual is not discarded: reveal the r bits of T and recover Y. M has a fair uniform sector law given B. See R1 for the proof.

## R2.H2: remaining conditional costs

Writing pi_g(B,t) for sector probabilities, for any prior prefix w let a and b denote the corresponding positive masses of its two possible next bits. The likelihood increments are 2a/(a+b) and 2b/(a+b). Their log width is |log(a/b)|. The exponent-one inverse moment is 1+(a-b)^2/(4ab). If a uniform orbit ratio K>=1 bounds every sector mass relative to every other sector mass, matched suffix sums give a<=Kb and b<=Ka. The squared-width cost is at most r(log K)^2, independent of the number of earlier neutral observations. Conditional Hoeffding then yields a log inverse p-moment bound r*p*(p+1)*(log K)^2/8. Alternatively target the prefix odds directly, a weaker sufficient condition. All statements apply at finite cutoff; no lattice-uniform K at weak coupling is proved.

## R2.H3: a rare-fiber obstruction

For a binary sector, choose a rare neutral base of weight 1/n^2 with sector probabilities (1/n,1-1/n) and fair probabilities elsewhere. Under the fair mixture the global inverse first moment tends to one, but the conditional rare moment grows at least n/4 and its log width is log(n-1). Thus even very small unconditional inverse excess does not force the deterministic conditional width needed by W6. This is an abstract counterexample to an implication, not a counterexample to Wilson dynamics.

## Evidence and physical next objectives

The reproducible exact finite checks use center-valued links and rational tables, not Haar sampling. Run python3 experiments/check.py. The associated Lean declarations concern finite sums and scalar algebra only; see the actual kernel receipt. The measurable quotient/Haar statement, conditional martingale estimate, physically uniform posterior comparison and OS/continuum mass gap remain separate obligations. For this order the charged posterior is the decisive unknown: obtain an essential uniform finite-volume, weak-coupling estimate on pi_g(B,t), or identify a weaker admissible conditional cost adapted to actual rare fibers. For other reveal orders, check charged observations and the neutral residual without using spurious independence. Investigate novelty against the center symmetry and transfer-matrix literature before external submission.

## References

Wilson, K. G. (1974). Confinement of quarks. Phys. Rev. D 10, 2445. DOI 10.1103/PhysRevD.10.2445.

Osterwalder, K., Seiler, E. (1978). Gauge field theories on a lattice. Annals of Physics 110, 440-471. DOI 10.1016/0003-4916(78)90039-8.

Hoeffding, W. (1963). Probability inequalities for sums of bounded random variables. JASA 58, 13-30. DOI 10.1080/01621459.1963.10500830.

W6-D1 original https://github.com/ilakkmanoharan/YangMillsResearch/pull/11 ; H13T https://github.com/ilakkmanoharan/YangMillsResearch/pull/92 ; H13T-A https://github.com/ilakkmanoharan/YangMillsResearch/pull/95 ; H13T-E https://github.com/ilakkmanoharan/YangMillsResearch/pull/108 . R1 and R2 companion sources are included in this packet.
