import Mathlib.Combinatorics.SimpleGraph.Girth

open SimpleGraph

variable {V : Type*} {G : SimpleGraph V} {a b x y : V}

-- Common-neighbor uniqueness under the walk-based no-quadrilateral hypothesis.
example (noFour : ∀ w : G.Walk a a, w.IsCycle → w.length ≠ 4)
    (hab : a ≠ b) (hax : G.Adj a x) (hbx : G.Adj b x) (hay : G.Adj a y)
    (hby : G.Adj b y) : x = y :=
  commonNeighbors_subsingleton_of_no_four_cycle noFour hab
    (G.mem_commonNeighbors.mpr ⟨hax, hbx⟩) (G.mem_commonNeighbors.mpr ⟨hay, hby⟩)

-- This specializes the graph theorem to the two fixed anchors in the SAT catalogue.
theorem forcedByTwoAnchorsOfFiveLeEgirth (h : 5 ≤ G.egirth) (image : V → V)
    (hab : a ≠ b) (fixedA : image a = a) (fixedB : image b = b)
    (hax : G.Adj a x) (hbx : G.Adj b x)
    (preservesA : G.Adj (image a) (image x)) (preservesB : G.Adj (image b) (image x)) :
    image x = x := by
  rw [fixedA] at preservesA
  rw [fixedB] at preservesB
  exact commonNeighbors_subsingleton_of_five_le_egirth h hab
    (G.mem_commonNeighbors.mpr ⟨preservesA, preservesB⟩)
    (G.mem_commonNeighbors.mpr ⟨hax, hbx⟩)

#print axioms SimpleGraph.commonNeighbors_subsingleton_of_no_four_cycle
#print axioms SimpleGraph.commonNeighbors_subsingleton_of_five_le_egirth
#print axioms forcedByTwoAnchorsOfFiveLeEgirth
