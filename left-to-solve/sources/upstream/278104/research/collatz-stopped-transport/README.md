# Stopped transport with full-support weights

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Reduction and hypothesis

Let $T$ be the ordinary Collatz map on positive integers, with 1 absorbing after its first visit. Give seed $n\ge1$ mass $p_n=2^{-n}$ and let $U_t$ be the sum of masses for seeds that have yet to reach 1 by time $t$. The universal hypothesis is $U_t\to0$ as $t\to\infty$. This is equivalent to the [registered Collatz conjecture](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) and is open.

## Proof

A seed $n$ that has yet to hit 1 supplies $U_t\ge p_n>0$. If $U_t$ becomes arbitrarily small, every seed must therefore hit. Conversely, for $\varepsilon>0$ choose $m$ so $2^{-m}<\varepsilon$. If every seed hits, the maximum of the first-arrival times for the seeds from 1 through $m$ is finite. After that time the remaining mass is at most $2^{-m}$. The mass is nonincreasing because reaching 1 is an absorbing event, so becoming arbitrarily small is equivalent to tending to zero. The two implications also apply to every summable full-support sequence of positive weights, using its tail sum in place of $2^{-m}$.

## Lean evidence

`Formal/StoppedTransport.lean` checks `finite_prefix_hitting_time` and `arbitrarily_small_mass_iff_all_hit`. The interface numbers seeds from 0, so seed index $i$ represents the positive integer $i+1$. It assumes persistent hits, positive mass for each seed, the contribution of any unabsorbed seed, and the finite-prefix tail bound. The paper supplies these conditions for the stopped Collatz map and geometric weights. Run `lake env lean /absolute/path/to/Formal/StoppedTransport.lean` from a Mathlib checkout at the version in `Formal/AXIOMS.txt`.

The proof uses a deterministic hitting-time argument on a countable state space. Tao's transport theorem concerns logarithmic density and orbit minima. The premise that $U_t\to0$ under a full-support distribution still requires a universal argument. [Tao, *Almost all orbits of the Collatz map attain almost bounded values*](https://doi.org/10.1017/fmp.2022.8) · [Shared research discussion](https://chatgpt.com/share/6b1df6ea-6fa8-83ea-bef9-ebb77dd7d69d)

**AI assistance.** OpenAI Codex assisted with exposition, drafting, and the Lean source.
