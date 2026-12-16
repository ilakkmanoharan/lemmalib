# SAT catalogue by module

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Every linked declaration points to its literal Lean statement and proof at a fixed commit. The [declaration ledger](declarations.json) has one record per theorem or example, with the exact source signature, source line, paper links and original kernel axiom report where available.

## Search and certified solvers

### Fixed-order residual caching

[`SatBoundary.lean` with 78 named declarations and 4 checked examples](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBoundary.lean)

For a fixed order, live assignments must satisfy fully assigned clauses, boundary lists must cover the active variables with length at most b, and retained residuals must be pairwise distinct. The bound (1+2m·2^b) counts generated children in that model. The separate resolution lemma requires both parent clauses.

General residual semantics overlap with Std CNF. Keep the fixed-order, selector-family and projected-CNF developments together until a venue agrees on the representation.

[`residual_eq_of_agree_on_boundary`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBoundary.lean#L48) · [`fixed_order_task_bound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBoundary.lean#L1251) · [`learn_resolvent`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBoundary.lean#L818) · [`eliminate_selectors`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBoundary.lean#L333)

[Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np) · [Certified Clause Learning and Neural Ranking in SAT Search](https://sci-layer.vercel.app/articles/certified-clause-learning-neural-sat)

### Total-work accounting

[`SatNeuralReduction.lean` with 4 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatNeuralReduction.lean)

Correctness, a polynomial phase count, a polynomial per-phase cost and a complete work ledger are supplied premises. The implication gives a polynomial bound on the recorded machine work.

The source run model remains research evidence. A general polynomial bound for an actual SAT implementation remains open.

[`checked_reduction`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatNeuralReduction.lean#L38) · [`phase_work_model`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatNeuralReduction.lean#L73) · [`probes_from_expanded_misses`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatNeuralReduction.lean#L65)

[An Exact Neural Guided SAT Solver and Its Work Bounds](https://sci-layer.vercel.app/articles/exact-neural-sat-work-bounds)

### Adaptive splitting and exact caching

[`SatNeuralCache.lean` with 23 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatNeuralCache.lean)

The lower bounds use the specified selector policy and cache-run accounting. The upper bound assumes keys come from the stage and w-bit code pool with the stated local and comparison costs.

Keep the policy and cache models with their exact counterexamples. Width-bounded keys for arbitrary residuals remain open.

[`residual_is_restriction`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatNeuralCache.lean#L64) · [`exponentialKeys`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatNeuralCache.lean#L242) · [`exponentialCacheWork`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatNeuralCache.lean#L376) · [`boundedWidthCacheWork`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatNeuralCache.lean#L411)

[An Exact Neural Guided SAT Solver and Its Work Bounds](https://sci-layer.vercel.app/articles/exact-neural-sat-work-bounds) · [Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np)

### Components and variable renaming

[`SatRenamingCache.lean` with 28 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatRenamingCache.lean)

The lower bound assumes a sound occurrence-renaming key and a closed cache for the anchored model. The component lemma applies to a supplied decomposition into components.

Std already provides core relabeling semantics. The anchored selector-first counterexample uses the research model.

[`formulaRenamingSatisfiable`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatRenamingCache.lean#L435) · [`componentSatisfiable`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatRenamingCache.lean#L390) · [`residualsDistinctUnderRenaming`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatRenamingCache.lean#L484) · [`exponentialRenamedKeys`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatRenamingCache.lean#L563)

[Certified Clause Learning and Neural Ranking in SAT Search](https://sci-layer.vercel.app/articles/certified-clause-learning-neural-sat) · [Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np)

### Conflict-first and pigeonhole shortcuts

[`SatAdaptiveCache.lean` with 7 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatAdaptiveCache.lean)

Conflict-first closes the anchored example. Restriction of a functional grid uses a chosen true hole. The exact n(n+1)/2 count applies to the merged row model.

The count is distinct from a bound on arbitrary search trees. Keep the model-specific shortcuts with the example.

[`conflictFirstUnits`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatAdaptiveCache.lean#L12) · [`restrictAnyHole`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatAdaptiveCache.lean#L119) · [`mergedRowBranches_exact`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatAdaptiveCache.lean#L143)

[Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np) · [LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register)

### Adaptive frontier criterion

[`SatCacheFrontier.lean` with 2 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatCacheFrontier.lean)

A complete surviving depth-d prefix, pairwise occurrence-non-isomorphic residuals, a sound canonical key and probe coverage imply at least 2^d probes.

A general binary-tree lemma can be reviewed on its own. The hypothesis that survival and separation hold for every adaptive splitter remains open.

[`frontier_length`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatCacheFrontier.lean#L15) · [`frontierCacheLowerBound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatCacheFrontier.lean#L26)

[Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np) · [LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register)

### SAT with a supplied narrow decomposition

[`SatLogWidth.lean` with 14 named declarations and 3 checked examples](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatLogWidth.lean)

Decider correctness assumes a valid supplied tree. The work calculation additionally assumes a node bound and a logarithmic width cap in the scan-work model.

The source solver remains integrated with its supplied certificate. Decomposition discovery and compiled runtime require separate evidence.

[`key_sound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatLogWidth.lean#L127) · [`table_spec`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatLogWidth.lean#L156) · [`decideSAT_spec`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatLogWidth.lean#L211) · [`log_width_work`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatLogWidth.lean#L290)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np)

### Checking decomposition certificates

[`SatDecompositionChecker.lean` with 6 named declarations and 5 checked examples](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatDecompositionChecker.lean)

An accepted certificate establishes validity, width at most the cap, and equivalence between the Boolean answer and SAT. Overlap keys compare the shared assignments.

Keep the checker with its certificate types and SAT semantics.

[`checkDecomposition_spec`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatDecompositionChecker.lean#L47) · [`checkedSAT_spec`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatDecompositionChecker.lean#L55) · [`overlapKey_spec`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatDecompositionChecker.lean#L71)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np)

### Deterministic trie-indexed joins

[`SatIndexedJoin.lean` with 11 named declarations and 3 checked examples](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatIndexedJoin.lean)

Trie lookup and indexed joins implement the existing table calculation. The work bound assumes the stated node and logarithmic width bounds and counts its indexed operations.

Consider reusable trie properties only against the existing data-structure API. The SAT join depends on the decomposition checker.

[`contains_build`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatIndexedJoin.lean#L48) · [`indexedTable_eq`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatIndexedJoin.lean#L84) · [`checkedIndexedSAT_eq`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatIndexedJoin.lean#L97) · [`indexed_log_width_work`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatIndexedJoin.lean#L184)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np)

### Checker bit-cost accounting

[`SatCheckerCost.lean` with 14 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatCheckerCost.lean)

The 48c(n+1)^4 checker bound assumes both encoded cell counts are at most n and charges the operations in the declared model.

Retain the exact work ledger with the checker.

[`checkerSlots_le`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatCheckerCost.lean#L175) · [`checker_bit_bound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatCheckerCost.lean#L199)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [An Exact Neural Guided SAT Solver and Its Work Bounds](https://sci-layer.vercel.app/articles/exact-neural-sat-work-bounds)

### Packet decoding and composed costs

[`SatEncodedCost.lean` with 16 named declarations and 2 checked examples](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatEncodedCost.lean)

Canonical decode and encode agree in the specified packet encoding. Soundness follows when execution yields an answer. The bit-work bound covers the declared packet ledger, including the width cap checked on the packet.

Keep the packet codec with its checker. Its ledger covers the modeled packet operations.

[`decode_encode`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatEncodedCost.lean#L196) · [`decode_canonical`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatEncodedCost.lean#L218) · [`run_sound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatEncodedCost.lean#L254) · [`packet_bit_bound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatEncodedCost.lean#L278)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [An Exact Neural Guided SAT Solver and Its Work Bounds](https://sci-layer.vercel.app/articles/exact-neural-sat-work-bounds)

### Staged bit-machine primitives

[`SatBitMachine.lean` with 20 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBitMachine.lean)

The staged pipeline equals encoded execution. Dispatch fuel is bounded when each charged call has width at most n.

The later RAM execution results are separate. Retain the staged interface and call assumptions.

[`numeral_sim`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBitMachine.lean#L110) · [`trie_lookup_sim`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBitMachine.lean#L167) · [`stagedRun_eq`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBitMachine.lean#L350) · [`dispatchFuel_le`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBitMachine.lean#L374)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [An Exact Neural Guided SAT Solver and Its Work Bounds](https://sci-layer.vercel.app/articles/exact-neural-sat-work-bounds)

## Resolution, RUP, and DRAT

### Transporting cached resolution proofs

[`SatResolutionCache.lean` with 11 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCache.lean)

Guard lifting assumes the guard contains all literals falsified by the restriction. Cached replay also requires bounded input derivations and renamed-clause coverage.

The result uses its specific derivation system and budget. A stand-alone Archive packet would need shared clause semantics.

[`transport_refutation`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCache.lean#L45) · [`liftRestrictedRefutation`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCache.lean#L118) · [`splitRefutation`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCache.lean#L139) · [`expandCache`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCache.lean#L179)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Certified Clause Learning and Neural Ranking in SAT Search](https://sci-layer.vercel.app/articles/certified-clause-learning-neural-sat)

### Resolution DAG compilation

[`SatResolutionDag.lean` with 24 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionDag.lean)

Compilation assumes a valid cache run and an empty clause in its visible or base clauses. The exponential-guard witness uses the stated conflict family and cost.

The model-specific guard compiler depends on the resolution cache layer.

[`compilePlainRefutation`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionDag.lean#L298) · [`boundBySupport`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionDag.lean#L202) · [`exponentialGuards`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionDag.lean#L403)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Certified Clause Learning and Neural Ranking in SAT Search](https://sci-layer.vercel.app/articles/certified-clause-learning-neural-sat)

### Trimming replay guards

[`SatResolutionSlice.lean` with 21 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionSlice.lean)

A bounded replay exposing the empty clause gives a pure trace with at most A+(M+1)·2^s inference lines. Transfer additionally requires a lower bound for every pure refutation of that base.

Keep the replay and transfer together. The output bound concerns the combined budget.

[`sliceRefutation`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionSlice.lean#L60) · [`boundedReplayPure`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionSlice.lean#L322) · [`lowerBoundTransfers`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionSlice.lean#L332)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Certified Clause Learning and Neural Ranking in SAT Search](https://sci-layer.vercel.app/articles/certified-clause-learning-neural-sat)

### Replay trade-offs

[`SatResolutionParameters.lean` with 23 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionParameters.lean)

Exact counts concern the constrained family, and the replay lower bound assumes a valid bounded replay exposing the empty clause.

Keep the examples and exact budget trade-offs with the compiler.

[`replayTradeoff`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionParameters.lean#L94) · [`excludesFixedBudgets`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionParameters.lean#L102) · [`pureExact`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionParameters.lean#L192) · [`trimmedStepGuard`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionParameters.lean#L208)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Certified Clause Learning and Neural Ranking in SAT Search](https://sci-layer.vercel.app/articles/certified-clause-learning-neural-sat)

### Unary pigeonhole encoding and transfer

[`SatResolutionPigeonhole.lean` with 8 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionPigeonhole.lean)

The encodings give input size and unsatisfiability. Generic transfer assumes the stated pure-resolution lower bound, accounts for input lines where required, and then bounds the combined replay budget.

Use Haken credit for the prior lower bound. The unconditional specialized resolution lower bound is checked in the restriction module.

[`inputSize`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionPigeonhole.lean#L49) · [`unsatisfiable`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionPigeonhole.lean#L102) · [`transfer`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionPigeonhole.lean#L156) · [`superpolynomialReplay`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionPigeonhole.lean#L175)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Haken, The intractability of resolution](https://doi.org/10.1016/0304-3975(85)90144-6)

### Critical assignments and greedy restrictions

[`SatResolutionCritical.lean` with 29 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCritical.lean)

The bottleneck needs a pure trace crossing the bad-row threshold with n>0 and k≥1. Greedy restriction assumes a nonempty edge grid and a lower supported-width bound for every tracked clause.

Keep the incidence accounting with its exact trace and critical-assignment definitions.

[`bottleneck`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCritical.lean#L398) · [`greedyRestriction`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCritical.lean#L583)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Haken, The intractability of resolution](https://doi.org/10.1016/0304-3975(85)90144-6)

### Exponential pigeonhole resolution bound

[`SatResolutionRestriction.lean` with 53 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRestriction.lean)

A pure refutation of unary pigeonhole with m>0 and 144m≤n has at least 2^m inference lines. The separate replay result applies to the checked replay budget.

The lower bound is for the declared pure DAG resolution system and its budget transfer.

[`restrictRefutation`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRestriction.lean#L250) · [`pigeonholeExponentialOfLe`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRestriction.lean#L828) · [`pigeonholeReplayExponential`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRestriction.lean#L841) · [`pigeonholeSuperpolynomialResolution`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRestriction.lean#L942)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Haken, The intractability of resolution](https://doi.org/10.1016/0304-3975(85)90144-6)

### Bounded-fan-in semantic proofs

[`SatResolutionStrong.lean` with 14 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionStrong.lean)

Lower bounds assume the allowed semantic rule fan-in, the registered initial clauses and sufficient holes. The unbounded fan-in rule admits a one-line refutation.

The counterexample fixes the scope of the bounded-fan-in result.

[`functionalOntoExponentialWith`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionStrong.lean#L166) · [`growingFanInExponential`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionStrong.lean#L196) · [`unboundedFanInOneLine`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionStrong.lean#L206)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Haken, The intractability of resolution](https://doi.org/10.1016/0304-3975(85)90144-6)

### RUP propagation budget

[`SatResolutionRup.lean` with 15 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRup.lean)

Budget equivalence counts the model's propagated units on the RUP side and pure inference lines on the resolution side.

The RUP addition count has a distinct proof. Lean already has executable LRAT checking infrastructure.

[`compileRefutation`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRup.lean#L161) · [`equalBudget`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRup.lean#L223) · [`pigeonholeRupExponential`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRup.lean#L235)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Haken, The intractability of resolution](https://doi.org/10.1016/0304-3975(85)90144-6)

### RUP additions with fresh variables

[`SatResolutionRupAdditions.lean` with 25 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRupAdditions.lean)

Projection fixes variables outside the input vocabulary, even when the trace introduces fresh names. The final exponential addition bound requires at least 9,216 holes.

The proof concerns RUP. Keep the clause-addition metric separate from propagation cost and full DRAT.

[`projectTrace`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRupAdditions.lean#L215) · [`pigeonholeAdditionProduct`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRupAdditions.lean#L309) · [`pigeonholeAdditionExponential`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionRupAdditions.lean#L344)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Haken, The intractability of resolution](https://doi.org/10.1016/0304-3975(85)90144-6)

### RAT soundness and projection limit

[`SatResolutionDrat.lean` with 21 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionDrat.lean)

The pivot-repair proof gives RAT satisfiability preservation. Projection requires a surviving clause and a pivot inside the retained vocabulary. A concrete fresh-pivot example violates the unrestricted statement.

Compare the RAT semantics against the existing LRAT checker before any API proposal.

[`ratPreservesSatisfiability`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionDrat.lean#L95) · [`projectRatOn`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionDrat.lean#L165) · [`freshPivotBreaksProjection`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionDrat.lean#L349) · [`extendedResolutionToDrat`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionDrat.lean#L325)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Cook, A short proof of the pigeon hole principle using extended resolution](https://doi.org/10.1145/1008335.1008338)

### Polynomial pigeonhole DRAT refutations

[`SatResolutionCook.lean` with 37 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCook.lean)

The trace is for unary pigeonhole and the upper bound 12n⁴ counts additions in the stated DRAT model. The construction formalizes Cook-style extension gates.

A complete specialized Archive proposal would depend on agreed proof-system definitions, and should cite Cook.

[`pigeonholeDrat`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCook.lean#L564) · [`additionCountClosed`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCook.lean#L574) · [`additionCountQuartic`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatResolutionCook.lean#L585)

[LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Cook, A short proof of the pigeon hole principle using extended resolution](https://doi.org/10.1145/1008335.1008338)

## Tseitin search and canonical keys

### Cycle collisions on a rigid graph

[`SatTseitinCache.lean` with 18 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinCache.lean)

Counting 2^|es| distinct labelled charges assumes a pivot order for the deletion list. The collision and rigidity certificates use the specific Frucht graph.

Fixed-graph certificates can accompany the research. They supply no uniform adaptive lower bound.

[`labelledCharges_count`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinCache.lean#L125) · [`fruchtRigid`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinCache.lean#L191) · [`fruchtCNFCollision`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinCache.lean#L295)

[High Girth and Cache Collisions in Tseitin Search](https://sci-layer.vercel.app/articles/high-girth-tseitin-cache)

### Girth and labelled charge equality

[`SatTseitinGirth.lean` with 11 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinGirth.lean)

Charge comparison uses two assignments with lengths equal to the edge-list length. The 2^k count assumes an edge sublist shorter than the minimum length of an even support. Closed-walk parity uses a walk witness.

Walk incidence parity can fit the SimpleGraph API. The charge result uses a list-model distance premise.

[`charge_collision_iff`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinGirth.lean#L83) · [`below_distance_count`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinGirth.lean#L125) · [`walk_boundary`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinGirth.lean#L151) · [`closed_walk_even`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinGirth.lean#L165)

[High Girth and Cache Collisions in Tseitin Search](https://sci-layer.vercel.app/articles/high-girth-tseitin-cache)

### Surviving odd components

[`SatTseitinExpansion.lean` with 14 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinExpansion.lean)

The history count assumes per-path edge and bridge accounting, the component count, total boundary bound and the cut lower bounds. Merging additionally assumes coverage and a cap on every group.

Uniform survival and bounds on the number of histories per key remain open.

[`giantExists`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinExpansion.lean#L26) · [`keepOddAcrossBridge`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinExpansion.lean#L49) · [`exponentialHistoriesFromPartitions`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinExpansion.lean#L145) · [`exponentAfterMerging`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinExpansion.lean#L173)

[High Girth and Cache Collisions in Tseitin Search](https://sci-layer.vercel.app/articles/high-girth-tseitin-cache) · [LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register)

### History multiplicity for an aligned residual

[`SatTseitinFibers.lean` with 12 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinFibers.lean)

An aligned fiber uses independent retained columns, distinct words and a shared target. The key count assumes enough forks, at most 2^a aligned classes per key and 2^q histories per class, with a+q within the fork exponent.

The uniform aligned-cover bound remains open. Contraction uses explicit bucket membership and duplicate conditions.

[`alignedFiberBound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinFibers.lean#L98) · [`canonicalFiberBound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinFibers.lean#L136) · [`keyCountFromAlignedCovers`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinFibers.lean#L141) · [`collapsedCharge`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinFibers.lean#L200)

[High Girth and Cache Collisions in Tseitin Search](https://sci-layer.vercel.app/articles/high-girth-tseitin-cache) · [LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register)

### Deleted edge sets and residual alignments

[`SatTseitinAlignment.lean` with 16 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinAlignment.lean)

Defect bounds use deletion of cut edges and preservation of visible edges. Counting also needs an explicit allowed alignment cover and exterior-bit budget.

The Frucht collision concerns different deletion sets. Root rigidity alone leaves the uniform alignment bound open.

[`labelledDeletionDetermined`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinAlignment.lean#L16) · [`alignmentDefect`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinAlignment.lean#L67) · [`alignmentClassBound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinAlignment.lean#L98) · [`fruchtSameCanonicalResidual`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinAlignment.lean#L178)

[High Girth and Cache Collisions in Tseitin Search](https://sci-layer.vercel.app/articles/high-girth-tseitin-cache) · [LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register)

### Robust asymmetry and restricted embeddings

[`SatTseitinRobustAlignment.lean` with 19 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinRobustAlignment.lean)

A positive defect coefficient controls moved support. A proper anchored support and maximum degree give the per-support count. The key lower bound needs the sum of alignment, exterior and fiber losses within the fork exponent.

The checked cubic example shows the coarse estimate can consume that exponent.

[`supportFromResidual`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinRobustAlignment.lean#L15) · [`fixedSupportBound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinRobustAlignment.lean#L143) · [`keysWithRobustAlignmentBudget`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinRobustAlignment.lean#L340) · [`cubicEstimateLimit`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinRobustAlignment.lean#L371)

[High Girth and Cache Collisions in Tseitin Search](https://sci-layer.vercel.app/articles/high-girth-tseitin-cache) · [LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register)

### Boundary constraints and injectivity

[`SatTseitinBoundarySupports.lean` with 22 named declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinBoundarySupports.lean)

Two anchors require absence of quadrilaterals. The improved anchored count assumes an injective traversal and degree bound. The finite certificate checks supports of size at most three on the 32-vertex fixture.

Graph common-neighbour uniqueness is separable from the cache model. The fixture count leaves the all-policy inequality open.

[`commonNeighborUnique`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinBoundarySupports.lean#L9) · [`forcedByTwoAnchors`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinBoundarySupports.lean#L25) · [`anchoredInjectiveBound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinBoundarySupports.lean#L317) · [`fixtureSmallAlignment`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinBoundarySupports.lean#L429)

[High Girth and Cache Collisions in Tseitin Search](https://sci-layer.vercel.app/articles/high-girth-tseitin-cache) · [LemmaPilot P versus NP claim register](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register)

