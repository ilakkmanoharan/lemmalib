import Mathlib.Algebra.Order.Round
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Nat.Prime.Basic

/-!
At time t, a relative speed w clears radius δ on the unit circle exactly
when δ ≤ |t*w-z| for every integer z. Rounding one time for a set of
speeds to the pair-sum grid of an additional speed preserves clearance
if the loss M/(2q) is covered by the original margin.
-/

namespace LonelyRunner.GridRounding

/-- For any member s of S, rounding to the grid with denominator V+s
copies s's clearance to V and costs at most M/(2*(V+s)) on S. -/
theorem extend_at_pair_sum (S : Set ℝ) (V s M t d δ : ℝ)
    (hs : s ∈ S) (hq : 0 < V + s) (ht : 0 ≤ t)
    (hbound : ∀ w ∈ S, |w| ≤ M)
    (hclear : ∀ w ∈ S, ∀ z : ℤ, d ≤ |t * w - z|)
    (hmargin : M / (2 * (V + s)) ≤ d - δ) :
    ∃ a : ℤ, 0 ≤ a ∧
      ∀ w ∈ insert V S, ∀ z : ℤ, δ ≤ |((a : ℝ) / (V + s)) * w - z| := by
  let q := V + s
  let a := round (q * t)
  have hq' : 0 < q := hq
  have ha : 0 ≤ a := by
    dsimp [a]
    rw [round_eq]
    exact Int.floor_nonneg.mpr (by positivity)
  have hstep : |t - (a : ℝ) / q| ≤ (1 / 2) / q := by
    rw [← mul_div_cancel_right₀ t hq'.ne', ← sub_div, abs_div, abs_of_pos hq']
    exact div_le_div_of_nonneg_right (by simpa [a, mul_comm] using abs_sub_round (q * t)) hq'.le
  have hretained (w : ℝ) (hw : w ∈ S) (z : ℤ) :
      δ ≤ |((a : ℝ) / q) * w - z| := by
    have hshift := mul_le_mul hstep (hbound w hw) (abs_nonneg w)
      (show 0 ≤ (1 / 2 : ℝ) / q by positivity)
    have htriangle : |t * w - z| ≤ |(t - (a : ℝ) / q) * w| +
        |((a : ℝ) / q) * w - z| := by
      calc
        _ = |(t - (a : ℝ) / q) * w + (((a : ℝ) / q) * w - z)| := by
          congr 1
          ring
        _ ≤ _ := abs_add_le _ _
    rw [abs_mul] at htriangle
    have hcost : ((1 / 2 : ℝ) / q) * M = M / (2 * (V + s)) := by
      dsimp [q]
      field_simp
    rw [hcost] at hshift
    linarith [hclear w hw z]
  refine ⟨a, ha, ?_⟩
  intro w hw z
  rcases Set.mem_insert_iff.mp hw with hwV | hw
  · subst w
    have hsum : ((a : ℝ) / q) * (V + s) = a := div_mul_cancel₀ _ hq'.ne'
    have hcopy : ((a : ℝ) / q) * V - z =
        -(((a : ℝ) / q) * s - ((a - z : ℤ) : ℝ)) := by
      push_cast
      linarith [mul_add ((a : ℝ) / q) V s]
    change δ ≤ |((a : ℝ) / q) * V - z|
    rw [hcopy, abs_neg]
    exact hretained s hs (a - z)
  · exact hretained w hw z

#print axioms extend_at_pair_sum

end LonelyRunner.GridRounding

namespace LonelyRunner.LargeSpeedSlack

private theorem shift_loss (a b v : ℝ) (z : ℤ) (hv : 0 ≤ v) :
    |a*v-z| ≤ |a-b| * v+ |b*v-z| := by
  calc
    _ = |(a-b)*v+(b*v-z)| := by congr 1; ring
    _ ≤ |(a-b)*v| + |b*v-z| := abs_add_le _ _
    _ = _ := by rw [abs_mul,abs_of_nonneg hv]

private theorem point_above (n : ℤ) (g : ℝ) (hg : g < 1/2) (z : ℤ) :
    g ≤ |(n:ℝ)+g-z| := by
  by_cases h : z ≤ n
  · have hh : (z:ℝ) ≤ n := by exact_mod_cast h
    linarith [le_abs_self ((n:ℝ)+g-z)]
  · have hh : (n:ℝ)+1 ≤ z := by exact_mod_cast (show n+1≤z by omega)
    linarith [neg_le_abs ((n:ℝ)+g-z)]

/-- Within a phase displacement less than G, an open distance above δ
is attained if G>δ and δ<1/2. The time shift may go in either direction. -/
private theorem escape (x δ G : ℝ) (hδ : 0≤δ) (hhalf : δ<1/2) (hG : δ<G) :
    ∃ y g : ℝ, |y-x|<G ∧ δ<g ∧ ∀ z : ℤ, g≤ |y-z| := by
  let g := (δ+min G (1/2))/2
  have hmin : δ<min G (1/2) := lt_min hG hhalf
  have hlow : δ<g := by dsimp [g]; linarith
  have htop : g<min G (1/2) := by dsimp [g]; linarith
  have hgg : g<G := htop.trans_le (min_le_left _ _)
  have hg2 : g<1/2 := htop.trans_le (min_le_right _ _)
  by_cases hx : ∀ z : ℤ, g≤ |x-z|
  · exact ⟨x,g,by simp; linarith,hlow,hx⟩
  push Not at hx
  obtain ⟨n,hn⟩ := hx
  have hh := abs_lt.mp hn
  by_cases h : (n:ℝ)≤x
  · refine ⟨n+g,g,abs_lt.mpr ⟨by linarith,by linarith⟩,hlow,point_above n g hg2⟩
  · refine ⟨n-g,g,abs_lt.mpr ⟨by linarith,by linarith⟩,hlow,?_⟩
    intro z
    have hp := point_above (-n) g hg2 (-z)
    rwa [Int.cast_neg,Int.cast_neg,show -(n:ℝ)+g- -(z:ℝ) = -((n:ℝ)-g-z) by ring,abs_neg] at hp

/-- If a nonempty core bounded by M has clearance c at t₀, an added
speed V≥M preserves a positive-length interval above δ once
(c−δ)V>δM and 0≤δ<min(c,1/2). This uses both sides of the core window. -/
theorem extend {ι : Type*} [Nonempty ι] (v : ι → ℝ) (M V c δ t₀ : ℝ)
    (hM : 0<M) (hV : M≤V) (hv : ∀ i, 0≤v i ∧ v i≤M)
    (hδ : 0≤δ) (hhalf : δ<1/2) (hc : δ<c) (ht : 0≤t₀)
    (hclear : ∀ i (z : ℤ), c≤ |t₀*v i-z|) (hsep : δ*M<(c-δ)*V) :
    ∃ L R : ℝ, 0≤L ∧ L<R ∧ ∀ t ∈ Set.Icc L R,
      (∀ i (z : ℤ), δ< |t*v i-z|) ∧ ∀ z : ℤ, δ< |t*V-z| := by
  let r := (c-δ)/M
  have hr : 0<r := div_pos (sub_pos.mpr hc) hM
  have hrM : r*M=c-δ := div_mul_cancel₀ _ hM.ne'
  have hVpos : 0<V := hM.trans_le hV
  have hrV : δ<r*V := by
    apply (lt_of_mul_lt_mul_right (a:=M) ?_ hM.le)
    calc
      δ*M < (c-δ)*V := hsep
      _ = r*V*M := by rw [← hrM]; ring
  obtain ⟨y,g,hy,hg,hyg⟩ := escape (t₀*V) δ (r*V) hδ hhalf hrV
  let T := y/V
  have hTV : T*V = y := div_mul_cancel₀ _ hVpos.ne'
  have hd : |T-t₀|<r := by
    apply (lt_of_mul_lt_mul_right (a:=V) ?_ hVpos.le)
    rw [←abs_of_pos hVpos, ←abs_mul]
    rw [abs_of_pos hVpos,sub_mul,hTV]
    exact hy
  have hT : 0≤T := by
    obtain ⟨i⟩ := ‹Nonempty ι›
    have h₀ := hclear i 0
    rw [Int.cast_zero,sub_zero,abs_of_nonneg (mul_nonneg ht (hv i).1)] at h₀
    have htr : r ≤ t₀ := by
      apply le_of_mul_le_mul_right (a:=M) ?_ hM
      rw [hrM]
      linarith [mul_le_mul_of_nonneg_left (hv i).2 ht]
    have := abs_lt.mp hd
    linarith
  let c' := c-|T-t₀| * M
  have hc' : δ<c' := by
    dsimp [c']
    have hh := mul_lt_mul_of_pos_right hd hM
    linarith
  have hcore (i : ι) (z : ℤ) : c'≤ |T*v i-z| := by
    have h := shift_loss t₀ T (v i) z (hv i).1
    rw [abs_sub_comm t₀ T] at h
    dsimp [c']
    linarith only [h,hclear i z,mul_le_mul_of_nonneg_left (hv i).2 (abs_nonneg (T-t₀))]
  let d := min c' g
  have hd' : δ<d := lt_min hc' hg
  have hbase (w : ℝ) (hw : (∃ i, w=v i) ∨ w=V) :
      0≤w ∧ w≤V ∧ ∀ z : ℤ, d≤ |T*w-z| := by
    rcases hw with ⟨i,rfl⟩ | rfl
    · exact ⟨(hv i).1,(hv i).2.trans hV,fun z => (min_le_left c' g).trans (hcore i z)⟩
    · exact ⟨hVpos.le,le_rfl,fun z => (min_le_right c' g).trans (hTV ▸ hyg z)⟩
  let ε := (d-δ)/(2*V)
  have hε : 0<ε := div_pos (sub_pos.mpr hd') (by positivity)
  have hεV : ε*(2*V)=d-δ := div_mul_cancel₀ _ (by positivity)
  refine ⟨T,T+ε,hT,by linarith,?_⟩
  intro t hm
  have hadd (w : ℝ) (hw : (∃ i, w=v i) ∨ w=V) (z : ℤ) : δ< |t*w-z| := by
    have ⟨hw₀,hwV,hwc⟩ := hbase w hw
    have hdist : |T-t|≤ε := by rw [abs_of_nonpos (sub_nonpos.mpr hm.1)]; linarith [hm.2]
    have htri := shift_loss T t w z hw₀
    have hstep := mul_le_mul hdist hwV hw₀ hε.le
    nlinarith only [hstep,htri,hwc z,hd',hεV]
  exact ⟨fun i z => hadd _ (Or.inl ⟨i,rfl⟩) z,fun z => hadd _ (Or.inr rfl) z⟩

/-- At the thresholds 1/15 and 1/17 the speed cutoff is V>15M/2. -/
theorem fifteen_to_seventeen {ι : Type*} [Nonempty ι] (v : ι → ℝ) (M V t₀ : ℝ)
    (hM : 0<M) (hv : ∀ i, 0≤v i ∧ v i≤M)
    (ht : 0≤t₀) (hclear : ∀ i (z : ℤ), 1/15 ≤ |t₀*v i-z|)
    (hsep : 15*M<2*V) :
    ∃ L R : ℝ, 0≤L ∧ L<R ∧ ∀ t ∈ Set.Icc L R,
      (∀ i (z : ℤ), 1/17 < |t*v i-z|) ∧ ∀ z : ℤ, 1/17 < |t*V-z| := by
  apply extend v M V (1/15) (1/17) t₀ hM (by linarith) hv (by norm_num)
    (by norm_num) (by norm_num) ht hclear
  linarith

#print axioms extend
#print axioms fifteen_to_seventeen

end LonelyRunner.LargeSpeedSlack

namespace LonelyRunner.GridSampling

/-- A closed interval at least one grid step wide contains a grid point.
The explicit numerator is the ceiling of the scaled left endpoint. -/
theorem ceil_mem {L R q : ℝ} (hL : 0 ≤ L) (hq : 0 < q)
    (hwidth : 1 / q ≤ R - L) :
    ∃ a : ℤ, 0 ≤ a ∧ (a : ℝ) / q ∈ Set.Icc L R := by
  let a := ⌈q * L⌉
  have hleft : q * L ≤ (a : ℝ) := Int.le_ceil _
  have ha : 0 ≤ a := by exact_mod_cast (mul_nonneg hq.le hL).trans hleft
  have hright : (a : ℝ) < q * L + 1 := Int.ceil_lt_add_one _
  have hstep : 1 ≤ (R - L) * q := (div_le_iff₀ hq).mp hwidth
  refine ⟨a, ha, ⟨?_, ?_⟩⟩
  · exact (le_div_iff₀ hq).2 (by simpa [mul_comm] using hleft)
  · exact (div_le_iff₀ hq).2 (by linarith [mul_comm q L, mul_comm q R, sub_mul R L q])

theorem clears_band {x δ : ℝ} {k : ℤ} (hlo : (k : ℝ)+δ ≤ x)
    (hhi : x ≤ (k : ℝ)+1-δ) (z : ℤ) : δ ≤ |x-z| := by
  by_cases hz : z ≤ k
  · have hzR : (z : ℝ) ≤ k := by exact_mod_cast hz
    exact le_trans (by linarith) (le_abs_self _)
  · have hz' : k+1 ≤ z := by omega
    have hzR : (k : ℝ)+1 ≤ z := by exact_mod_cast hz'
    exact le_trans (by linarith) (neg_le_abs _)

/-- A free-speed window can absorb fourteen consecutive speeds by anchoring the
phase of the first speed at the lower edge of a lap band. -/
theorem anchor_fourteen {L R m δ : ℝ}
    (hm : 0 < m) (hδ : 0 ≤ δ) (hL : δ/m ≤ L) (hR : 13*R ≤ 1-2*δ)
    (hlen : 1/m ≤ R-L) :
    ∃ t ∈ Set.Icc L R, ∀ j : ℕ, j < 14 → ∀ z : ℤ, δ ≤ |t*(m+(j : ℝ))-z| := by
  obtain ⟨a, _, hleft, hright⟩ := ceil_mem
    (show 0 ≤ L-δ/m by linarith) hm
    (show 1/m ≤ (R-δ/m)-(L-δ/m) by linarith)
  let t := (a : ℝ)/m + δ/m
  have htL : L ≤ t := by dsimp [t]; linarith
  have htR : t ≤ R := by dsimp [t]; linarith
  have ht : 0 ≤ t := ((div_nonneg hδ hm.le).trans hL).trans htL
  have hphase : t*m = (a : ℝ)+δ := by
    dsimp [t]
    rw [add_mul, div_mul_cancel₀ _ hm.ne', div_mul_cancel₀ _ hm.ne']
  refine ⟨t, ⟨htL, htR⟩, ?_⟩
  intro j hj z
  have hjR : (j : ℝ) ≤ 13 := by exact_mod_cast (show j ≤ 13 by omega)
  have hlow : 0 ≤ t * (j : ℝ) := mul_nonneg ht (by positivity)
  have hhigh : t * (j : ℝ) ≤ 1-2*δ := by
    have hu := mul_le_mul htR hjR (Nat.cast_nonneg j) (ht.trans htR)
    linarith
  apply clears_band (k := a) _ _ z <;> rw [mul_add, hphase] <;> linarith

/-- Anchoring at the left edge of a lap band can leave an entire window
open to the right, provided its worst-case phase loss fits the band. -/
theorem anchor_fourteen_window {L R m δ ℓ : ℝ}
    (hm : 0 < m) (hδ : 0 ≤ δ) (hL : δ/m ≤ L) (hℓ : 0 ≤ ℓ)
    (hbudget : 13*R+(m+13)*ℓ ≤ 1-2*δ)
    (hlen : 1/m ≤ R-ℓ-L) :
    ∃ t : ℝ, L ≤ t ∧ t+ℓ ≤ R ∧
      ∀ s ∈ Set.Icc t (t+ℓ), ∀ j : ℕ, j < 14 → ∀ z : ℤ, δ ≤ |s*(m+(j : ℝ))-z| := by
  obtain ⟨a, _, hleft, hright⟩ := ceil_mem
    (show 0 ≤ L-δ/m by linarith) hm
    (show 1/m ≤ (R-ℓ-δ/m)-(L-δ/m) by linarith)
  let t := (a : ℝ)/m + δ/m
  have htL : L ≤ t := by dsimp [t]; linarith
  have htR : t+ℓ ≤ R := by dsimp [t]; linarith
  have ht : 0 ≤ t := ((div_nonneg hδ hm.le).trans hL).trans htL
  have hphase : t*m = (a : ℝ)+δ := by
    dsimp [t]
    rw [add_mul, div_mul_cancel₀ _ hm.ne', div_mul_cancel₀ _ hm.ne']
  refine ⟨t, htL, htR, ?_⟩
  intro s hs j hj z
  have hjR : (j : ℝ) ≤ 13 := by exact_mod_cast (show j ≤ 13 by omega)
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
  have hs0 : 0 ≤ s := ht.trans hs.1
  have hsm : 0 ≤ s-t := sub_nonneg.mpr hs.1
  have hlo : t*m ≤ s*m := mul_le_mul_of_nonneg_right hs.1 hm.le
  have hlowJ : 0 ≤ s*(j : ℝ) := mul_nonneg hs0 hj0
  have htime : t ≤ R := by linarith
  have hR0 : 0 ≤ R := ht.trans htime
  have hhighJ : t*(j : ℝ) ≤ R*13 := mul_le_mul htime hjR hj0 hR0
  have hshift : (s-t)*(m+(j : ℝ)) ≤ ℓ*(m+13) :=
    mul_le_mul (by linarith [hs.2]) (by linarith) (add_nonneg hm.le hj0) hℓ
  have he : s*(m+(j : ℝ)) = t*m+t*(j : ℝ)+(s-t)*(m+(j : ℝ)) := by ring
  apply clears_band (k := a) _ _ z
  · rw [mul_add]
    linarith
  · rw [he, hphase]
    linarith

/-- At clearance δ, one extra phase always clears somewhere in any closed
interval of phase length at least 2δ. -/
theorem clear_one_on_interval {x y δ : ℝ}
    (hδ : 0 ≤ δ) (hhalf : δ ≤ 1/2) (hxy : x+2*δ ≤ y) :
    ∃ s ∈ Set.Icc x y, ∀ z : ℤ, δ ≤ |s-z| := by
  let k := ⌊x⌋
  have hk : (k : ℝ) ≤ x := Int.floor_le x
  have hk' : x < (k : ℝ)+1 := Int.lt_floor_add_one x
  by_cases hlo : x < (k : ℝ)+δ
  · refine ⟨(k : ℝ)+δ, ⟨hlo.le, by linarith⟩, ?_⟩
    exact clears_band le_rfl (by linarith)
  · by_cases hhi : x ≤ (k : ℝ)+1-δ
    · refine ⟨x, ⟨le_rfl, by linarith⟩, ?_⟩
      exact clears_band (le_of_not_gt hlo) hhi
    · refine ⟨(k : ℝ)+1+δ, ⟨by linarith, by linarith⟩, ?_⟩
      apply clears_band (k := k+1) <;> push_cast <;> linarith

/-- The time strip obtained by requiring the fourth speed to stay in one lap.
The upper bound on its speed ensures the strip is at least 1/m wide. -/
theorem moderate_fourth_band_with_left {m d B : ℝ} (hm : 1018 ≤ m) (hd : 1 ≤ d)
    (hB : 1/19 ≤ B) (hroom : 1/d + 1/m ≤ 9/152-B)
    (hsize : 19*d ≤ 16*(m+13)) :
    ∃ L R : ℝ, ∃ k : ℕ, B ≤ L ∧ R ≤ 9/152 ∧ 1/m ≤ R-L ∧
      ((k : ℝ)+1/19)/d ≤ L ∧ R ≤ ((k : ℝ)+18/19)/d := by
  have hmP : 0 < m := by linarith
  have hdP : 0 < d := by linarith
  have hshift : (1:ℝ)/19/d ≤ B := ((div_le_iff₀ hdP).2 (by linarith) : (1:ℝ)/19/d ≤ 1/19).trans hB
  have hwidth : 1/d ≤ (9/152-1/m-1/19/d)-(B-1/19/d) := by linarith
  obtain ⟨a, ha, hlo, hhi⟩ := ceil_mem (sub_nonneg.mpr hshift) hdP hwidth
  let L := (a : ℝ)/d+1/19/d
  have he : (a.toNat : ℝ) = a := by
    rw [← Int.cast_natCast, Int.toNat_of_nonneg ha]
  have hL : ((a.toNat : ℝ)+1/19)/d = L := by rw [he,add_div]
  refine ⟨L,L+1/m,a.toNat,by dsimp [L]; linarith,by dsimp [L]; linarith,
    by linarith,hL.le,?_⟩
  have hdm : d/m ≤ 17/19 := (div_le_iff₀ hmP).2 (by linarith)
  apply (le_div_iff₀ hdP).2
  rw [add_mul, ← hL, div_mul_cancel₀ _ hdP.ne', div_mul_eq_mul_div, one_mul]
  linarith

theorem moderate_fourth_band {m d : ℝ} (hm : 1018 ≤ m) (hd : 200 ≤ d)
    (hsize : 19*d ≤ 16*(m+13)) :
    ∃ L R : ℝ, ∃ k : ℕ, (1:ℝ)/19 ≤ L ∧ R ≤ 9/152 ∧ 1/m ≤ R-L ∧
      ((k : ℝ)+1/19)/d ≤ L ∧ R ≤ ((k : ℝ)+18/19)/d := by
  have hmP : 0 < m := by linarith
  have hdP : 0 < d := by linarith
  have hmI : 1/m ≤ 1/1018 := (div_le_iff₀ hmP).2 (by linarith)
  have hdI : 1/d ≤ 1/200 := (div_le_iff₀ hdP).2 (by linarith)
  exact moderate_fourth_band_with_left hm (by linarith) le_rfl (by linarith) hsize

/-- A fast fourth speed crosses a full bad arc while the block remains clear
in the common strip [1/19, 9/152]. -/
theorem fast_fourth_in_strip_with_left {m d B : ℝ} (hm : 1018 ≤ m)
    (hB : 1/19 ≤ B) (hB' : B ≤ 20/361)
    (hd : 16*(m+13) ≤ 19*d) :
    ∃ t ∈ Set.Icc B (9/152),
      (∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|) ∧
      ∀ z : ℤ, (1:ℝ)/19 ≤ |t*d-z| := by
  let M := m+13
  let ℓ := 1/(8*M)
  have hmP : 0 < m := by linarith
  have hM : 0 < M := by dsimp [M]; linarith
  have hdP : 0 < d := by linarith
  have hℓ : 0 ≤ ℓ := by dsimp [ℓ]; positivity
  have hproduct : M*ℓ = 1/8 := by dsimp [ℓ]; field_simp
  have hmI : 1/m ≤ 1/1018 := (div_le_iff₀ hmP).2 (by linarith)
  have hℓI : ℓ ≤ 1/8144 := by
    dsimp [ℓ]
    apply (div_le_iff₀ (show 0 < 8*M by positivity)).2
    dsimp [M]
    linarith
  obtain ⟨a, haL, haR, hblock⟩ := anchor_fourteen_window hmP
    (show 0 ≤ (1:ℝ)/19 by norm_num) (((div_le_iff₀ hmP).2 (by linarith) : (1:ℝ)/19/m ≤ 1/19).trans hB) hℓ
    (show 13*(9/152:ℝ)+M*ℓ ≤ 1-2*(1/19) by rw [hproduct]; norm_num)
    (show 1/m ≤ 9/152-ℓ-B by linarith)
  have hp : 16*(M*ℓ) ≤ 19*(d*ℓ) := by
    simpa only [mul_assoc] using mul_le_mul_of_nonneg_right hd hℓ
  rw [hproduct] at hp
  have hphaseLen : a*d+2*(1/19:ℝ) ≤ (a+ℓ)*d := by
    rw [add_mul]
    linarith
  obtain ⟨x, hx, hnew⟩ := clear_one_on_interval
    (show 0 ≤ (1:ℝ)/19 by norm_num) (by norm_num) hphaseLen
  let t := x/d
  have ht : t ∈ Set.Icc a (a+ℓ) :=
    ⟨(le_div_iff₀ hdP).2 hx.1, (div_le_iff₀ hdP).2 hx.2⟩
  refine ⟨t, ⟨haL.trans ht.1, ht.2.trans haR⟩, hblock t ht, ?_⟩
  intro z
  have hphase : t*d = x := div_mul_cancel₀ _ hdP.ne'
  rw [hphase]
  exact hnew z

theorem fast_fourth_in_strip {m d : ℝ} (hm : 1018 ≤ m)
    (hd : 16*(m+13) ≤ 19*d) :
    ∃ t ∈ Set.Icc ((1:ℝ)/19) (9/152),
      (∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|) ∧
      ∀ z : ℤ, (1:ℝ)/19 ≤ |t*d-z| :=
  fast_fourth_in_strip_with_left hm le_rfl (by norm_num) hd

/-- The common strip used for speeds 1 through 16 does not extend to
arbitrary triples: speeds 17, 18, and 19 cannot all clear there. -/
theorem common_strip_barrier {t : ℝ} (ht : t ∈ Set.Icc ((1:ℝ)/19) (9/152)) :
    ¬ ((1:ℝ)/19 ≤ |17*t-1| ∧ (1:ℝ)/19 ≤ |18*t-1| ∧ (1:ℝ)/19 ≤ |19*t-1|) := by
  rintro ⟨h17,h18,h19⟩
  by_cases h : 0 ≤ 18*t-1
  · rw [abs_of_nonneg h] at h18
    have hbad : |17*t-1| < (1:ℝ)/19 := abs_lt.mpr ⟨by linarith, by linarith [ht.2]⟩
    exact (not_lt_of_ge h17) hbad
  · rw [abs_of_nonpos (le_of_not_ge h)] at h18
    have he : 19*t-1 = 0 := by linarith [ht.1]
    rw [he, abs_zero] at h19
    norm_num at h19

end LonelyRunner.GridSampling

namespace LonelyRunner.ConsecutiveGridCertificate

def ResidueCertificate (vs : List ℕ) (a q : ℕ) : Prop :=
  0 < q ∧ ∀ v ∈ vs, q ≤ 19 * ((a*v) % q) ∧ 19 * ((a*v) % q) ≤ 18*q

def CircleWitness (vs : List ℕ) : Prop :=
  ∃ t : ℝ, 0 ≤ t ∧ ∀ v ∈ vs, 1 / 19 ≤ dist ((t * (v : ℝ) : ℝ) : UnitAddCircle) 0

theorem phase_dist (a q v : ℕ) :
    dist ((((a : ℝ) / q) * (v : ℝ) : ℝ) : UnitAddCircle) 0 =
      (min ((a*v) % q) (q - (a*v) % q) : ℕ) / (q : ℝ) := by
  rw [dist_zero_right, UnitAddCircle.norm_eq]
  rw [div_mul_eq_mul_div, ← Nat.cast_mul, abs_sub_round_div_natCast_eq]

theorem sound {vs : List ℕ} {a q : ℕ} (cert : ResidueCertificate vs a q) : CircleWitness vs := by
  obtain ⟨hq, h⟩ := cert
  refine ⟨(a : ℝ)/q, by positivity, ?_⟩
  intro v hv
  rw [phase_dist]
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  let r := (a*v)%q
  obtain ⟨hl, hu⟩ := h v hv
  have hr : r ≤ q := (Nat.mod_lt _ hq).le
  have hlR : (q : ℝ) ≤ 19 * (r : ℝ) := by exact_mod_cast hl
  have huR : 19 * (r : ℝ) ≤ 18 * (q : ℝ) := by exact_mod_cast hu
  rw [Nat.cast_min, Nat.cast_sub hr, ← min_div_div_right hqR.le, le_min_iff]
  constructor <;> apply (le_div_iff₀ hqR).2 <;> linarith

theorem residue_of_no_divisors {vs : List ℕ} {q : ℕ} (hq : 0 < q) (hmax : q ≤ 19)
    (hn : ∀ v ∈ vs, ¬ q ∣ v) : ResidueCertificate vs 1 q := by
  refine ⟨hq, ?_⟩
  intro v hv
  have hpos : 0 < v%q := Nat.pos_of_ne_zero fun he => hn v hv (Nat.dvd_of_mod_eq_zero he)
  have hlt := Nat.mod_lt v hq
  simp only [one_mul]
  omega

def block (m a b c d : ℕ) : List ℕ := List.range' m 14 ++ [a,b,c,d]

/-- A denominator at most 19 works exactly when it divides no listed speed.
For a block of fourteen consecutive speeds, denominators below 15 always fail. -/
theorem short_grid_iff (m a b c d : ℕ) :
    (∃ q n : ℕ, 0 < q ∧ q ≤ 19 ∧ ResidueCertificate (block m a b c d) n q) ↔
    ∃ q : ℕ, 15 ≤ q ∧ q ≤ 19 ∧ ∀ v ∈ block m a b c d, ¬ q ∣ v := by
  constructor
  · rintro ⟨q, n, hq, hmax, _, cert⟩
    have hd : ∀ v ∈ block m a b c d, ¬ q ∣ v := by
      intro v hv hd
      have h := (cert v hv).1
      rw [Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right hd n), Nat.mul_zero] at h
      omega
    refine ⟨q, ?_, hmax, hd⟩
    by_contra! hlt
    let s := m + q - 1
    have hr := Nat.mod_lt s hq
    exact hd (s - s % q) (List.mem_append_left _ (List.mem_range'_1.mpr
      ⟨by dsimp [s] at *; omega, by dsimp [s] at *; omega⟩)) (Nat.dvd_sub_mod s)
  · rintro ⟨q, hq, hmax, hd⟩
    exact ⟨q, 1, by omega, hmax, residue_of_no_divisors (by omega) hmax hd⟩

theorem fourteen_consecutive_of_short_grid (m a b c d : ℕ)
    (h : ∃ q : ℕ, 15 ≤ q ∧ q ≤ 19 ∧ ∀ v ∈ block m a b c d, ¬ q ∣ v) :
    CircleWitness (block m a b c d) := by
  obtain ⟨q, n, _, _, hcert⟩ := (short_grid_iff m a b c d).2 h
  exact sound hcert

theorem consecutive_1018_residue : ResidueCertificate (block 1018 1 2 3 19) 2 35 := by
  unfold ResidueCertificate
  decide

/-- The same rational time works for an infinite residue class of block starts. -/
theorem consecutive_1018_shift_residue (k : ℕ) :
    ResidueCertificate (block (1018+35*k) 1 2 3 19) 2 35 := by
  have base := consecutive_1018_residue.2
  refine ⟨by decide, ?_⟩
  intro v hv
  simp only [block, List.mem_append] at hv
  rcases hv with hv | hv
  · obtain ⟨j, hj, rfl⟩ := List.mem_range'.1 hv
    have hb : 1018 + j ∈ block 1018 1 2 3 19 := by
      apply List.mem_append_left
      exact List.mem_range'_1.2 ⟨by omega, by omega⟩
    have h := base _ hb
    have hmod : 2 * (1018 + 35*k + 1*j) % 35 = 2 * (1018+j) % 35 := by
      rw [show 2 * (1018 + 35*k + 1*j) = 2 * (1018+j) + 35 * (2*k) by omega,
        Nat.add_mul_mod_self_left]
    rwa [hmod]
  · exact base v (List.mem_append_right _ hv)

theorem consecutive_1018_clear : CircleWitness (block 1018 1 2 3 19) :=
  sound consecutive_1018_residue

private def divisorFor (i : Fin 19) : ℕ :=
  ((1018 + i.val) / (i.val+1)) * (i.val+1)

private theorem divisorFor_mem : ∀ i : Fin 19, divisorFor i ∈ block 1018 1 2 3 19 := by
  decide

theorem consecutive_1018_no_short_grid (q : ℕ) (hq : 0 < q) (hq' : q ≤ 19) (a : ℕ) :
    ¬ ∀ v ∈ block 1018 1 2 3 19, 1/19 ≤
      dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0 := by
  intro h
  let i : Fin 19 := ⟨q-1, by omega⟩
  have hd : q ∣ divisorFor i := by
    have he : i.val + 1 = q := by dsimp [i]; omega
    unfold divisorFor
    rw [he]
    exact dvd_mul_left _ _
  have hc := h _ (divisorFor_mem i)
  rw [phase_dist, Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right hd a)] at hc
  norm_num at hc

theorem consecutive_1018_reciprocal :
    2 * (1 * 2 * 3 * 19 : ℕ) ≤ 25 * (2*3*19 + 1*3*19 + 1*2*19 + 1*2*3) := by
  decide

/-- No uniform finite denominator cutoff can settle the exact large-start leaf. -/
theorem no_uniform_denominator_bound (B : ℕ) :
    ∃ m : ℕ, 1018 ≤ m ∧ ∀ q : ℕ, 0 < q → q ≤ B → ∀ a : ℕ,
      ¬ ∀ v ∈ block m 1 2 3 19, 1/19 ≤
        dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0 := by
  let m := 1018 * B.factorial
  have hB := Nat.factorial_pos B
  refine ⟨m, by dsimp [m]; omega, ?_⟩
  intro q hq hBq a h
  have hm : m ∈ block m 1 2 3 19 :=
    List.mem_append_left _ (List.mem_range'_1.mpr ⟨le_rfl, by omega⟩)
  have hd : q ∣ m := dvd_mul_of_dvd_right (Nat.dvd_factorial hq hBq) _
  have hc := h m hm
  rw [phase_dist, Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right hd a)] at hc
  norm_num at hc

end LonelyRunner.ConsecutiveGridCertificate

namespace LonelyRunner.EndpointGrid

theorem residue_iff_clear (a q v : ℕ) (hq : 0 < q) :
    (q ≤ 19 * ((a*v) % q) ∧ 19 * ((a*v) % q) ≤ 18*q) ↔
    (1 : ℝ)/19 ≤ dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0 := by
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  let r := (a*v) % q
  have hr : r ≤ q := (Nat.mod_lt _ hq).le
  rw [dist_zero_right, UnitAddCircle.norm_eq, div_mul_eq_mul_div,
    ← Nat.cast_mul, abs_sub_round_div_natCast_eq, Nat.cast_min,
    Nat.cast_sub hr, ← min_div_div_right hqR.le, le_min_iff]
  change (q ≤ 19*r ∧ 19*r ≤ 18*q) ↔
    (1 : ℝ)/19 ≤ (r : ℝ)/q ∧ (1 : ℝ)/19 ≤ ((q : ℝ)-r)/q
  constructor
  · rintro ⟨hlo,hhi⟩
    have hl : (q : ℝ) ≤ 19*(r : ℝ) := by exact_mod_cast hlo
    have hh : 19*(r : ℝ) ≤ 18*(q : ℝ) := by exact_mod_cast hhi
    constructor <;> apply (le_div_iff₀ hqR).2 <;> linarith
  · rintro ⟨hl,hh⟩
    have hlo := (le_div_iff₀ hqR).1 hl
    have hhi := (le_div_iff₀ hqR).1 hh
    exact ⟨by exact_mod_cast (show (q : ℝ) ≤ 19*(r : ℝ) by linarith),
      by exact_mod_cast (show 19*(r : ℝ) ≤ 18*(q : ℝ) by linarith)⟩

/-- At clearance 1/19 any nonempty intersection of good lap bands has
a left endpoint on one of the input-dependent grids of denominator 19*v. -/
theorem certificate_iff (vs : List ℕ) (hne : vs ≠ []) (hv : ∀ v ∈ vs, 0 < v) :
    (∃ t : ℝ, 0 ≤ t ∧ ∀ v ∈ vs,
      (1 : ℝ)/19 ≤ dist ((t * (v : ℝ) : ℝ) : UnitAddCircle) 0) ↔
    ∃ w ∈ vs, ∃ a < 19*w, a % 19 = 1 ∧ ∀ v ∈ vs,
      19*w ≤ 19 * ((a*v) % (19*w)) ∧ 19 * ((a*v) % (19*w)) ≤ 18*(19*w) := by
  constructor
  · rintro ⟨t, ht, hclear⟩
    let k (v : ℕ) := ⌊t*(v : ℝ)⌋₊
    let left (v : ℕ) := ((k v : ℝ)+1/19)/(v : ℝ)
    have hband (v : ℕ) (hmem : v ∈ vs) :
        (k v : ℝ)+1/19 ≤ t*(v : ℝ) ∧ t*(v : ℝ) ≤ (k v : ℝ)+1-1/19 := by
      have h := hclear v hmem
      rw [dist_zero_right, UnitAddCircle.norm_eq, abs_sub_round_eq_min, le_min_iff] at h
      have he : Int.fract (t*(v : ℝ)) = t*(v : ℝ) - (k v : ℝ) := by
        dsimp [k]
        rw [Int.fract, ← Int.natCast_floor_eq_floor (mul_nonneg ht (Nat.cast_nonneg v)),
          Int.cast_natCast]
      rw [he] at h
      exact ⟨by linarith [h.1], by linarith [h.2]⟩
    have hneSet : vs.toFinset.Nonempty := by
      cases vs with
      | nil => exact (hne rfl).elim
      | cons v rest => exact ⟨v, by simp⟩
    obtain ⟨w, hw, hmax⟩ := vs.toFinset.exists_max_image left hneSet
    have hw' := List.mem_toFinset.mp hw
    have hwR : (0 : ℝ) < w := by exact_mod_cast (hv w hw')
    have hleft : left w ≤ t := (div_le_iff₀ hwR).2 (hband w hw').1
    let original := 19*k w+1
    let q := 19*w
    have hq : 0 < q := Nat.mul_pos (by decide) (hv w hw')
    have he : (original : ℝ)/q = left w := by
      dsimp [original, q, left]
      push_cast
      field_simp
    have hanchor : (original%q)%19 = 1 := by
      rw [Nat.mod_mod_of_dvd _ (dvd_mul_right 19 w)]
      dsimp [original]
      omega
    refine ⟨w, hw', original%q, Nat.mod_lt _ hq, hanchor, ?_⟩
    intro v hmem
    have hvR : (0 : ℝ) < v := by exact_mod_cast (hv v hmem)
    have hlo := (div_le_iff₀ hvR).1 (hmax v (List.mem_toFinset.mpr hmem))
    have hhi := (mul_le_mul_of_nonneg_right hleft hvR.le).trans (hband v hmem).2
    have hcert := (residue_iff_clear original q v hq).2 (by
      rw [he, dist_zero_right, UnitAddCircle.norm_eq]
      let z := round (left w * (v : ℝ))
      change (1:ℝ)/19 ≤ |left w * (v : ℝ) - z|
      by_cases hz : z ≤ (k v : ℤ)
      · have hzR : (z : ℝ) ≤ (k v : ℝ) := by exact_mod_cast hz
        exact (show (1:ℝ)/19 ≤ left w * (v : ℝ) - z by dsimp [left] at hlo; linarith).trans
          (le_abs_self _)
      · have hz' : (k v : ℤ)+1 ≤ z := by omega
        have hzR : (k v : ℝ)+1 ≤ z := by exact_mod_cast hz'
        exact (show (1:ℝ)/19 ≤ -(left w * (v : ℝ) - z) by linarith).trans (neg_le_abs _))
    have hmod : ((original % q)*v) % q = (original*v) % q := by
      rw [Nat.mul_mod (original % q), Nat.mod_mod, ← Nat.mul_mod]
    rwa [show 19*w = q by rfl, hmod]
  · rintro ⟨w, hw, a, _, _, ha⟩
    have hq : 0 < 19*w := by have := hv w hw; omega
    refine ⟨(a : ℝ)/(19*w : ℕ), div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _), ?_⟩
    intro v hmem
    exact (residue_iff_clear a _ v hq).1 (ha v hmem)

#print axioms certificate_iff

end LonelyRunner.EndpointGrid

namespace LonelyRunner.BoundedExtras

def finiteLeft (d k : ℕ) : ℚ := max (1/19) (((k : ℚ)+1/19)/d)
def finiteRight (d k : ℕ) : ℚ := min (9/152) (((k : ℚ)+18/19)/d)

private theorem finiteWidth :
    ∀ d : Fin 200, 0 < d.val → d.val ≠ 18 →
      ∃ k : Fin 13, (1 : ℚ)/1018 ≤ finiteRight d.val k.val - finiteLeft d.val k.val := by
  decide +kernel

theorem small_fourth_window (d : ℕ) (hd : 0 < d) (hsmall : d < 200) (h18 : d ≠ 18) :
    ∃ L R : ℝ, ∃ k : ℕ, (1:ℝ)/19 ≤ L ∧ R ≤ 9/152 ∧ 1/1018 ≤ R-L ∧
      ((k : ℝ)+1/19)/(d : ℝ) ≤ L ∧ R ≤ ((k : ℝ)+18/19)/(d : ℝ) := by
  obtain ⟨k, hk⟩ := finiteWidth ⟨d,hsmall⟩ hd h18
  let L := finiteLeft d k.val
  let R := finiteRight d k.val
  refine ⟨(L:ℝ),(R:ℝ),k.val, ?_, ?_, ?_, ?_, ?_⟩
  · have h := (Rat.cast_le (K := ℝ)).2 (show (1:ℚ)/19 ≤ L by exact le_max_left _ _)
    simpa [Rat.cast_div] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show R ≤ (9:ℚ)/152 by exact min_le_left _ _)
    simpa [Rat.cast_div] using h
  · have h := (Rat.cast_le (K := ℝ)).2 hk
    simpa [Rat.cast_div, Rat.cast_sub, L, R] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show ((k.val:ℚ)+1/19)/d ≤ L by exact le_max_right _ _)
    simpa [Rat.cast_div, Rat.cast_add] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show R ≤ ((k.val:ℚ)+18/19)/d by exact min_le_right _ _)
    simpa [Rat.cast_div, Rat.cast_add] using h

private def allSmallSpeeds (m : ℕ) : List ℕ :=
  List.range' m 14 ++ List.range' 1 16 ++ [18]

private def gridGood (m a q : ℕ) : Bool :=
  (allSmallSpeeds m).all fun v => decide
    (q ≤ 19*((a*v)%q) ∧ 19*((a*v)%q) ≤ 18*q)

private def boundedCandidates (m : ℕ) : List (ℕ × ℕ) :=
  [(1,19), (10,171), (19*((10*m-9+170)/171)+1,19*m),
    (19*(6*m/17-1)+1,19*m)]

private theorem bounded18 :
    ∀ m : Fin 350, (boundedCandidates (1018+m.val)).any
      (fun p => gridGood (1018+m.val) p.1 p.2) = true := by
  decide +kernel

/-- The only small extra whose common-band width can be less than 1/1018
has an exact four-candidate certificate for the required finite start range. -/
theorem fourth18_certificate (m : ℕ) (hm : 1018 ≤ m) (hhi : m < 1368) :
    ∃ a q : ℕ, 0 < q ∧ ∀ v ∈ allSmallSpeeds m,
      q ≤ 19*((a*v)%q) ∧ 19*((a*v)%q) ≤ 18*q := by
  let i : Fin 350 := ⟨m-1018, by omega⟩
  have he : 1018+i.val = m := by dsimp [i]; omega
  have h := bounded18 i
  rw [he, List.any_eq_true] at h
  obtain ⟨⟨a,q⟩, hmem, hg⟩ := h
  have hq : 0 < q := by
    simp [boundedCandidates] at hmem
    rcases hmem with h | h | h | h <;> omega
  refine ⟨a,q,hq,?_⟩
  intro v hv
  exact of_decide_eq_true ((List.all_eq_true.mp hg) v hv)

theorem fourth18_subset_certificate (m a b c : ℕ) (hm : 1018 ≤ m) (hhi : m < 1368)
    (hsmall : ∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) :
    ∃ n q : ℕ, 0 < q ∧ ∀ v ∈ List.range' m 14 ++ [a,b,c,18],
      q ≤ 19*((n*v)%q) ∧ 19*((n*v)%q) ≤ 18*q := by
  obtain ⟨n,q,hq,h⟩ := fourth18_certificate m hm hhi
  refine ⟨n,q,hq,?_⟩
  intro v hv
  apply h v
  rcases List.mem_append.1 hv with hv | hv
  · exact List.mem_append_left _ (List.mem_append_left _ hv)
  · change v ∈ [a,b,c] ++ [18] at hv
    rcases List.mem_append.1 hv with hv | hv
    · obtain ⟨hl,hr⟩ := hsmall v hv
      exact List.mem_append_left _ (List.mem_append_right _
        (List.mem_range'_1.mpr ⟨hl, by omega⟩))
    · exact List.mem_append_right _ hv

#print axioms small_fourth_window
#print axioms fourth18_subset_certificate

end LonelyRunner.BoundedExtras

namespace LonelyRunner.WiderExtras

def StripSpeed (v : ℕ) : Prop := (1 ≤ v ∧ v ≤ 16) ∨ (20 ≤ v ∧ v ≤ 32)

/-- All speeds that clear the entire existing strip. -/
def FullStripSpeed (v : ℕ) : Prop :=
  0 < v ∧ v ≤ 134 ∧ 9*v ≤ 8*(19*((v-1)/19)+18)

private def stripSpeeds : List ℕ :=
  (List.range' 1 134).filter (fun v => decide (9*v ≤ 8*(19*((v-1)/19)+18)))

private theorem stripSpeeds_mem {v : ℕ} (hv : FullStripSpeed v) : v ∈ stripSpeeds := by
  apply List.mem_filter.mpr
  exact ⟨List.mem_range'_1.mpr ⟨hv.1, by have := hv.2.1; omega⟩, decide_eq_true hv.2.2⟩

theorem stripSpeed_in_full {v : ℕ} (hv : StripSpeed v) : FullStripSpeed v := by
  rcases hv with h | h
  · have hk : (v-1)/19 = 0 := by omega
    refine ⟨by omega, by omega, ?_⟩
    rw [hk]
    omega
  · have hk : (v-1)/19 = 1 := by omega
    refine ⟨by omega, by omega, ?_⟩
    rw [hk]
    omega

private def allSpeeds (m : ℕ) : List ℕ :=
  List.range' m 14 ++ stripSpeeds ++ [18]

/-- Each row is the anchoring speed and lap from the endpoint search for
one start in 1018 through 1367, with all strip speeds and speed 18 present. -/
private def endpointRows : Array (ℕ × ℕ) := #[
  (115,27), (115,27), (116,75), (134,63), (1022,60), (1023,60), (1024,60), (1025,60),
  (1026,60), (1,0), (1,0), (1,0), (1,0), (1,0), (16,15), (16,15),
  (115,27), (58,17), (58,17), (58,17), (134,63), (1039,61), (1040,61), (1041,61),
  (1042,61), (1043,61), (18,1), (18,1), (1,0), (1,0), (1,0), (1,0),
  (1,0), (115,27), (58,17), (58,17), (58,17), (59,52), (59,52), (1057,62),
  (1058,62), (1059,62), (1060,62), (1061,62), (18,1), (18,1), (1064,560), (1,0),
  (1,0), (1,0), (1,0), (1,0), (39,16), (39,16), (39,16), (59,52),
  (1074,63), (1075,63), (1076,63), (1077,63), (1078,63), (18,1), (18,1), (1081,569),
  (16,15), (16,15), (1,0), (1,0), (1,0), (1,0), (1,0), (39,16),
  (40,7), (40,7), (40,7), (1093,64), (1094,64), (1095,64), (18,1), (18,1),
  (1098,578), (16,15), (16,15), (1101,65), (115,27), (1,0), (1,0), (1,0),
  (1,0), (1,0), (20,7), (20,7), (1110,65), (1111,65), (1112,65), (18,1),
  (18,1), (1115,587), (16,15), (16,15), (1118,66), (115,27), (58,17), (39,16),
  (1,0), (1,0), (1,0), (1,0), (1,0), (1127,66), (1128,66), (1129,66),
  (18,1), (18,1), (1132,596), (16,15), (16,15), (1135,67), (115,27), (58,17),
  (39,16), (39,16), (39,16), (1,0), (1,0), (1,0), (1,0), (1,0),
  (1146,67), (18,1), (18,1), (1149,605), (16,15), (16,15), (1152,68), (115,27),
  (58,17), (58,17), (58,17), (59,52), (20,7), (20,7), (1,0), (1,0),
  (1,0), (1,0), (1,0), (18,1), (18,1), (16,15), (16,15), (1169,69),
  (115,27), (115,27), (115,27), (59,52), (59,52), (40,7), (40,7), (40,7),
  (1178,69), (1,0), (1,0), (1,0), (1,0), (1,0), (16,15), (16,15),
  (1186,70), (115,27), (115,27), (115,27), (116,75), (134,63), (1192,70), (1193,70),
  (1194,70), (1195,70), (1196,70), (1197,70), (1,0), (1,0), (1,0), (1,0),
  (1,0), (1203,71), (1204,71), (116,75), (116,75), (116,75), (134,63), (1209,71),
  (1210,71), (1211,71), (1212,71), (1213,71), (1214,71), (18,1), (18,1), (1,0),
  (1,0), (1,0), (1,0), (1,0), (1222,72), (134,63), (134,63), (134,63),
  (1226,72), (1227,72), (1228,72), (1229,72), (1230,72), (1231,72), (1232,72), (18,1),
  (16,15), (16,15), (1,0), (1,0), (1,0), (1,0), (1,0), (134,63),
  (134,63), (1243,73), (1244,73), (1245,73), (1246,73), (1247,73), (1248,73), (1249,73),
  (18,1), (16,15), (16,15), (1253,74), (1254,74), (1,0), (1,0), (1,0),
  (1,0), (1,0), (1260,74), (1261,74), (1262,74), (1263,74), (1264,74), (1265,74),
  (1266,74), (18,1), (16,15), (16,15), (1270,75), (1271,75), (1272,75), (1273,75),
  (1,0), (1,0), (1,0), (1,0), (1,0), (1279,75), (1280,75), (1281,75),
  (1282,75), (1283,75), (18,1), (16,15), (16,15), (1287,76), (1288,76), (1289,76),
  (1290,76), (134,63), (134,63), (1,0), (1,0), (1,0), (1,0), (1,0),
  (20,7), (20,7), (1300,76), (18,1), (16,15), (16,15), (1304,77), (1305,77),
  (1306,77), (1307,77), (134,63), (134,63), (134,63), (1311,77), (1,0), (1,0),
  (1,0), (1,0), (1,0), (1317,77), (18,1), (16,15), (16,15), (1321,78),
  (1322,78), (1323,78), (1324,78), (134,63), (134,63), (134,63), (1328,78), (1329,78),
  (1330,78), (1,0), (1,0), (1,0), (1,0), (1,0), (16,15), (16,15),
  (1338,79), (1339,79), (1340,79), (1341,79), (134,63), (134,63), (134,63), (1345,79),
  (1346,79), (1347,79), (20,7), (20,7), (1,0), (1,0), (1,0), (1,0),
  (1,0), (1355,80), (1356,80), (1357,80), (1358,80), (134,63), (134,63), (134,63),
  (1362,80), (1363,80), (1364,80), (1365,80), (1366,80), (1367,80)
]

private def rowChecks (i : Fin 350) : Bool :=
  let (w,k) := endpointRows[i.val]?.getD (0,0)
  let q := 19*w
  let a := 19*k+1
  decide (0 < q) && (allSpeeds (1018+i.val)).all (fun v =>
    decide (q ≤ 19*((a*v)%q) ∧ 19*((a*v)%q) ≤ 18*q))

private theorem allRowsCheck : ∀ i : Fin 350, rowChecks i = true := by
  decide +kernel

theorem fourth18_full_certificate (m a b c : ℕ) (hm : 1018 ≤ m) (hhi : m < 1368)
    (hsmall : ∀ v ∈ [a,b,c], FullStripSpeed v) :
    ∃ n q : ℕ, 0 < q ∧ ∀ v ∈ List.range' m 14 ++ [a,b,c,18],
      q ≤ 19*((n*v)%q) ∧ 19*((n*v)%q) ≤ 18*q := by
  let i : Fin 350 := ⟨m-1018, by omega⟩
  have he : 1018+i.val = m := by dsimp [i]; omega
  have hh := allRowsCheck i
  unfold rowChecks at hh
  generalize hrow : (endpointRows[i.val]?.getD (0,0)) = row at hh
  obtain ⟨w,k⟩ := row
  dsimp only at hh
  rw [he, Bool.and_eq_true] at hh
  refine ⟨19*k+1,19*w,of_decide_eq_true hh.1,?_⟩
  intro v hv
  have hmem : v ∈ allSpeeds m := by
    rcases List.mem_append.1 hv with hv | hv
    · exact List.mem_append_left _ (List.mem_append_left _ hv)
    · change v ∈ [a,b,c] ++ [18] at hv
      rcases List.mem_append.1 hv with hv | hv
      · exact List.mem_append_left _ (List.mem_append_right _ (stripSpeeds_mem (hsmall v hv)))
      · exact List.mem_append_right _ hv
  exact of_decide_eq_true ((List.all_eq_true.mp hh.2) v hmem)

theorem fourth18_certificate (m a b c : ℕ) (hm : 1018 ≤ m) (hhi : m < 1368)
    (hsmall : ∀ v ∈ [a,b,c], StripSpeed v) :
    ∃ n q : ℕ, 0 < q ∧ ∀ v ∈ List.range' m 14 ++ [a,b,c,18],
      q ≤ 19*((n*v)%q) ∧ 19*((n*v)%q) ≤ 18*q :=
  fourth18_full_certificate m a b c hm hhi (fun v hv => stripSpeed_in_full (hsmall v hv))

#print axioms fourth18_full_certificate
#print axioms fourth18_certificate

end LonelyRunner.WiderExtras

namespace LonelyRunner.ShiftedStrip

def lap (v : ℕ) : ℕ := (20*v-19)/361

def Compatible (v : ℕ) : Prop :=
  0 < v ∧ v ≤ 218 ∧ 9*v ≤ 8*(19*lap v+18)

/-- The finite membership formula selects 104 candidate speeds. -/
theorem compatible_count :
    ((List.range' 1 218).filter (fun v => decide (9*v ≤ 8*(19*lap v+18)))).length = 104 := by
  decide +kernel

private def left (d k : ℕ) : ℚ := max (20/361) (((k : ℚ)+1/19)/d)
private def right (d k : ℕ) : ℚ := min (9/152) (((k : ℚ)+18/19)/d)

private theorem finiteWidth :
    ∀ d : Fin 400, 0 < d.val →
      ∃ k : Fin 25, (1 : ℚ)/3069 ≤ right d.val k.val-left d.val k.val := by
  decide +kernel

theorem small_band (d : ℕ) (hd : 0 < d) (hsmall : d < 400) :
    ∃ L R : ℝ, ∃ k : ℕ, (20:ℝ)/361 ≤ L ∧ R ≤ 9/152 ∧ 1/3069 ≤ R-L ∧
      ((k : ℝ)+1/19)/(d : ℝ) ≤ L ∧ R ≤ ((k : ℝ)+18/19)/(d : ℝ) := by
  obtain ⟨k, hk⟩ := finiteWidth ⟨d,hsmall⟩ hd
  let L := left d k.val
  let R := right d k.val
  refine ⟨(L:ℝ),(R:ℝ),k.val, ?_, ?_, ?_, ?_, ?_⟩
  · have h := (Rat.cast_le (K := ℝ)).2 (show (20:ℚ)/361 ≤ L by exact le_max_left _ _)
    simpa [Rat.cast_div] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show R ≤ (9:ℚ)/152 by exact min_le_left _ _)
    simpa [Rat.cast_div] using h
  · have h := (Rat.cast_le (K := ℝ)).2 hk
    simpa [Rat.cast_div, Rat.cast_sub, L, R] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show ((k.val:ℚ)+1/19)/d ≤ L by exact le_max_right _ _)
    simpa [Rat.cast_div, Rat.cast_add] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show R ≤ ((k.val:ℚ)+18/19)/d by exact min_le_right _ _)
    simpa [Rat.cast_div, Rat.cast_add] using h

#print axioms small_band

end LonelyRunner.ShiftedStrip

namespace LonelyRunner.CollapsedPrimeShell

/-- The exact two-point leaf has three numerical cases. -/
theorem regimes (k m : ℕ) (hk : 10 ≤ k) (hk' : k ≤ 12)
    (hp : Nat.Prime (k+1)) (hm : 8 ≤ m) (hm' : m ≤ 9) (hcollapse : m ≤ k-2) :
    (k=10 ∧ m=8) ∨ (k=12 ∧ (m=8 ∨ m=9)) := by
  have hk11 : k ≠ 11 := by
    rintro rfl
    exact (by decide : ¬ Nat.Prime 12) hp
  omega

/-- The endpoint piece's modular-to-circle conversion at an arbitrary integer threshold. -/
theorem residue_to_circle (p a q v : ℕ) (hp : 0 < p) (hq : 0 < q)
    (hl : q ≤ p*((a*v)%q)) (hh : p*((a*v)%q) ≤ (p-1)*q) :
    (1:ℝ)/(p : ℝ) ≤ dist ((((a : ℝ)/q)*(v : ℝ) : ℝ) : UnitAddCircle) 0 := by
  have hpR : (0:ℝ) < p := by exact_mod_cast hp
  have hqR : (0:ℝ) < q := by exact_mod_cast hq
  let r := (a*v)%q
  have hr : r ≤ q := (Nat.mod_lt _ hq).le
  have hlo : (q:ℝ) ≤ (p:ℝ)*(r:ℝ) := by exact_mod_cast hl
  have hhi : (p:ℝ)*(r:ℝ) ≤ ((p-1:ℕ):ℝ)*(q:ℝ) := by exact_mod_cast hh
  rw [Nat.cast_sub (show 1 ≤ p by omega),Nat.cast_one] at hhi
  rw [dist_zero_right, UnitAddCircle.norm_eq, div_mul_eq_mul_div,
    ← Nat.cast_mul, abs_sub_round_div_natCast_eq, Nat.cast_min, Nat.cast_sub hr,
    ← min_div_div_right hqR.le, le_min_iff]
  constructor <;> apply (le_div_iff₀ hqR).2 <;> field_simp <;> linarith

private theorem nonzero_slots_injective {p w : ℕ} (hp : Nat.Prime p)
    (hw : ¬ p ∣ w) :
    Function.Injective (fun j : Fin (p-1) => ((j.val+1)*w)%p) := by
  intro j l he
  by_contra hne
  have hcop := hp.coprime_iff_not_dvd.mpr hw
  have impossible (x y : Fin (p-1)) (hxy : x.val < y.val)
      (hres : ((x.val+1)*w)%p = ((y.val+1)*w)%p) : False := by
    have hle := Nat.mul_le_mul_right w (show x.val+1 ≤ y.val+1 by omega)
    have hd := (Nat.modEq_iff_dvd' hle).mp hres
    rw [← Nat.sub_mul] at hd
    have hbig := Nat.le_of_dvd (show 0 < y.val+1-(x.val+1) by omega)
      (hcop.dvd_of_dvd_mul_right hd)
    omega
  rcases lt_or_gt_of_ne (show j.val ≠ l.val from fun h => hne (Fin.ext h)) with h | h
  · exact impossible j l h he
  · exact impossible l j h he.symm

private theorem unit_slots {p m : ℕ} (hp : Nat.Prime p) (hm : m < p-1)
    (z : Fin m → ℕ) :
    ∃ j : ℕ, 0 < j ∧ j < p ∧ ∀ i, ¬ p ∣ z i →
      0 < (j*z i)%p ∧ (j*z i)%p ≤ p-2 := by
  classical
  have hp2 := hp.two_le
  have nz (j : Fin (p-1)) (i : Fin m) (hn : ¬ p ∣ z i) :
      0 < ((j.val+1)*z i)%p := by
    apply Nat.pos_of_ne_zero
    intro hz
    rcases hp.dvd_mul.mp (Nat.dvd_of_mod_eq_zero hz) with h | h
    · have := Nat.le_of_dvd (show 0 < j.val+1 by omega) h
      omega
    · exact hn h
  by_contra! h
  have hbad (j : Fin (p-1)) : ∃ i : Fin m, ¬ p ∣ z i ∧ ((j.val+1)*z i)%p = p-1 := by
    obtain ⟨i,hi,hfail⟩ := h (j.val+1) (by omega) (by omega)
    have hpos := nz j i hi
    have hlt := Nat.mod_lt ((j.val+1)*z i) hp.pos
    exact ⟨i,hi,by omega⟩
  choose f hf using hbad
  obtain ⟨j,l,hjl,he⟩ := Fintype.exists_ne_map_eq_of_card_lt f (by simpa using hm)
  have hres : ((j.val+1)*z (f j)) % p = ((l.val+1)*z (f j)) % p := by
    rw [(hf j).2, he, (hf l).2]
  exact hjl (nonzero_slots_injective hp (hf j).1 hres)

/-- One-sided shifts handle a singleton divisible shell when its speed is maximal.
Each other speed rules out at most one nonzero digit. -/
theorem singleton_maximal {p m : ℕ} (hp : Nat.Prime p) (hm : m < p-1)
    (z : Fin m → ℕ) (i₀ : Fin m) (hpos : 0 < z i₀) (_hdiv : p ∣ z i₀)
    (hmax : ∀ i, z i ≤ z i₀) (hsingle : ∀ i, p ∣ z i → i = i₀) :
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/(p : ℝ) ≤
      dist ((t*(z i : ℝ) : ℝ) : UnitAddCircle) 0 := by
  obtain ⟨j, _, _, hj⟩ := unit_slots hp hm z
  let V := z i₀
  let q := p*V
  let a := j*V+1
  have hq : 0 < q := Nat.mul_pos hp.pos hpos
  refine ⟨(a:ℝ)/q, by positivity, ?_⟩
  intro i
  let r := (j*z i)%p
  have hsplit : a*z i = (j*z i/p)*q + (V*r+z i) := by
    have he := Nat.div_add_mod (j*z i) p
    dsimp [a,q,r]
    nlinarith [congrArg (fun n : ℕ => n*V) he]
  have hp2 := hp.two_le
  have hV : 0 < V := hpos
  have hband : V ≤ V*r+z i ∧ V*r+z i ≤ (p-1)*V := by
    by_cases h : p ∣ z i
    · have hr : r = 0 := Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right h j)
      rw [hsingle i h, hr, mul_zero, zero_add]
      exact ⟨le_rfl, by exact le_mul_of_one_le_left (by omega) (by omega)⟩
    · obtain ⟨hr,hr'⟩ := hj i h
      have hlo : V*1 ≤ V*r := Nat.mul_le_mul_left _ hr
      have hhi : V*r ≤ V*(p-2) := Nat.mul_le_mul_left _ hr'
      have hmax' : z i ≤ V := hmax i
      have he : (p-1)*V = V*(p-2)+V := by
        rw [show p-1 = (p-2)+1 by omega, Nat.add_mul, one_mul, Nat.mul_comm (p-2)]
      rw [he]
      omega
  have hlt : V*r+z i < q := by
    have hstep : (p-1)*V < p*V := Nat.mul_lt_mul_of_pos_right (by omega) hV
    exact hband.2.trans_lt hstep
  have hre : (a*z i)%q = V*r+z i := by
    rw [hsplit, Nat.mul_comm (j*z i/p), Nat.mul_add_mod_self_left, Nat.mod_eq_of_lt hlt]
  apply residue_to_circle p a q (z i) hp.pos hq <;> rw [hre]
  · exact Nat.mul_le_mul_left p hband.1
  · simpa [q, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_left p hband.2

/-- At a common phase scale V, divisible speeds may occupy one or more
positions in [V,(p-1)V]. A nondivisible speed at most V costs one nonzero
digit, and a speed at most 2V costs at most two. -/
theorem bounded_shell {p m V : ℕ} (hp : Nat.Prime p) (hV : 0 < V)
    (z : Fin m → ℕ)
    (hDiv : ∀ i, p ∣ z i → V ≤ z i ∧ z i ≤ (p-1)*V)
    (hNondiv : ∀ i, ¬ p ∣ z i → z i ≤ 2*V)
    (hcost : (∑ i ∈ Finset.univ.filter (fun i => ¬ p ∣ z i),
      if z i ≤ V then 1 else 2) < p-1) :
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/(p : ℝ) ≤
      dist ((t*(z i : ℝ) : ℝ) : UnitAddCircle) 0 := by
  classical
  let U := Finset.univ.filter (fun i : Fin m => ¬ p ∣ z i)
  let residue (i : Fin m) (j : Fin (p-1)) := ((j.val+1)*z i)%p
  let bad (i : Fin m) : Finset (Fin (p-1)) :=
    Finset.univ.filter (fun j => (p-1)*V < V*residue i j+z i)
  have hp2 := hp.two_le
  have hcard : ∀ i ∈ U, (bad i).card ≤ if z i ≤ V then 1 else 2 := by
    intro i hi
    have hn : ¬ p ∣ z i := (Finset.mem_filter.mp hi).2
    have hinj : Function.Injective (residue i) := nonzero_slots_injective hp hn
    have hlt (j : Fin (p-1)) : residue i j < p := Nat.mod_lt _ hp.pos
    have hnum (j : Fin (p-1)) (hj : j ∈ bad i) : (p-1)*V < V*residue i j+z i :=
      (Finset.mem_filter.mp hj).2
    by_cases hslow : z i ≤ V
    · rw [if_pos hslow]
      have hbad (j : Fin (p-1)) (hj : j ∈ bad i) : residue i j = p-1 := by
        by_contra hne
        have hr : residue i j ≤ p-2 := by have := hlt j; omega
        have hv := Nat.mul_le_mul_left V hr
        have hsum : V*(p-2)+V = (p-1)*V := by
          rw [show p-1 = (p-2)+1 by omega, Nat.add_mul, one_mul, Nat.mul_comm (p-2)]
        have := hnum j hj
        omega
      exact Finset.card_le_one.mpr fun j hj k hk => hinj ((hbad j hj).trans (hbad k hk).symm)
    · rw [if_neg hslow]
      have hsubset : (bad i).image (residue i) ⊆ {p-2,p-1} := by
        intro r hr
        obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hr
        have ha := hlt j
        have hb := hnum j hj
        have hz := hNondiv i hn
        have hcase : residue i j = p-2 ∨ residue i j = p-1 := by
          by_contra! hne
          have ht : residue i j+2 ≤ p-1 := by omega
          have hm := Nat.mul_le_mul_left V ht
          rw [Nat.mul_add, Nat.mul_comm V (p-1), Nat.mul_comm V 2] at hm
          omega
        simpa [Finset.mem_insert, Finset.mem_singleton] using hcase
      rw [← Finset.card_image_of_injective (bad i) hinj]
      exact (Finset.card_le_card hsubset).trans (Finset.card_insert_le _ _)
  have hbound : (U.biUnion bad).card < p-1 :=
    (Finset.card_biUnion_le.trans (Finset.sum_le_sum hcard)).trans_lt hcost
  obtain ⟨j,hj⟩ : ∃ j : Fin (p-1), j ∉ U.biUnion bad := by
    by_contra! h
    have hall : U.biUnion bad = Finset.univ := Finset.eq_univ_of_forall h
    rw [hall, Finset.card_univ, Fintype.card_fin] at hbound
    omega
  let q := p*V
  let a := (j.val+1)*V+1
  have hq : 0 < q := Nat.mul_pos hp.pos hV
  refine ⟨(a:ℝ)/q, by positivity, ?_⟩
  intro i
  let r := residue i j
  have hadd : a*z i = ((j.val+1)*z i/p)*q + (V*r+z i) := by
    have he := Nat.div_add_mod ((j.val+1)*z i) p
    dsimp [a,q,r,residue]
    nlinarith [congrArg (fun n : ℕ => n*V) he]
  have hwindow : V ≤ V*r+z i ∧ V*r+z i ≤ (p-1)*V := by
    by_cases h : p ∣ z i
    · have hr : r = 0 := Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right h (j.val+1))
      rw [hr,mul_zero,zero_add]
      exact hDiv i h
    · have hr : 0 < r := by
        apply Nat.pos_of_ne_zero
        intro hzero
        rcases hp.dvd_mul.mp (Nat.dvd_of_mod_eq_zero hzero) with hD | hD
        · have := Nat.le_of_dvd (show 0 < j.val+1 by omega) hD
          omega
        · exact h hD
      have hlo := Nat.mul_le_mul_left V (show 1 ≤ r by omega)
      have hbad : j ∉ bad i := fun hj' => hj (Finset.mem_biUnion.mpr
        ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩, hj'⟩)
      refine ⟨by omega, ?_⟩
      by_contra! hb
      exact hbad (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hb⟩)
  have hlt : V*r+z i < q := hwindow.2.trans_lt
    (Nat.mul_lt_mul_of_pos_right (by omega) hV)
  have he : (a*z i)%q = V*r+z i := by
    rw [hadd, Nat.mul_comm (((j.val+1)*z i)/p), Nat.mul_add_mod_self_left, Nat.mod_eq_of_lt hlt]
  apply residue_to_circle p a q (z i) hp.pos hq <;> rw [he]
  · exact Nat.mul_le_mul_left p hwindow.1
  · simpa [q,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using Nat.mul_le_mul_left p hwindow.2

/-- Pairwise coprimality in the nondivisible shell makes the exact leaf's
thinning lower bound automatic when the shell has at least one spare index. -/
theorem thinning_lower_bound {m p s q c : ℕ} (z : Fin m → ℕ)
    (hc : 0 < c) (hcq : c < q)
    (hcard : s+1 ≤ (Finset.univ.filter (fun i => ¬ p ∣ z i)).card)
    (hpair : ∀ i j, ¬ p ∣ z i → ¬ p ∣ z j → i ≠ j → Nat.Coprime (z i) (z j)) :
    s ≤ (Finset.univ.filter (fun i => ¬ p ∣ z i ∧ ¬ q ∣ c*z i)).card := by
  let U := Finset.univ.filter (fun i => ¬ p ∣ z i)
  have hle : (U.filter (fun i => q ∣ c*z i)).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro i hi j hj
    by_contra hne
    obtain ⟨hiU,hiD⟩ := Finset.mem_filter.mp hi
    obtain ⟨hjU,hjD⟩ := Finset.mem_filter.mp hj
    have hcop := hpair i j (Finset.mem_filter.mp hiU).2 (Finset.mem_filter.mp hjU).2 hne
    have hh : q ∣ Nat.gcd (c*z i) (c*z j) := Nat.dvd_gcd hiD hjD
    rw [Nat.gcd_mul_left, hcop.gcd_eq_one, mul_one] at hh
    exact (not_le_of_gt hcq) (Nat.le_of_dvd hc hh)
  have he := Finset.card_filter_add_card_filter_not (s := U) (fun i => q ∣ c*z i)
  have hcompl : U.filter (fun i => ¬ q ∣ c*z i) =
      Finset.univ.filter (fun i => ¬ p ∣ z i ∧ ¬ q ∣ c*z i) := by
    dsimp [U]
    rw [Finset.filter_filter]
  rw [hcompl] at he
  change s+1 ≤ U.card at hcard
  omega

def eightSpeeds : Fin 8 → ℕ := ![7,9,19,23,29,110,132,200]

/-- An eight-speed tuple with both multiple divisible speeds and a larger
nondivisible speed. The common-phase proof works at scale 110. -/
theorem eight_speeds_example :
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/11 ≤
      dist ((t*(eightSpeeds i : ℝ) : ℝ) : UnitAddCircle) 0 :=
  bounded_shell (p := 11) (V := 110) (by decide) (by decide) eightSpeeds
    (by decide) (by decide) (by decide)

#print axioms bounded_shell
#print axioms thinning_lower_bound
#print axioms regimes
#print axioms singleton_maximal

end LonelyRunner.CollapsedPrimeShell
namespace LemmaPilotLonelyRunner

def Seed {m : ℕ} (v : Fin (m+1) → ℝ) (c : ℝ) : Prop :=
  ∃ t : ℝ, 0 ≤ t ∧ ∀ i (z : ℤ), c ≤ |t*v i-z|

def Clears {m : ℕ} (v : Fin (m+1) → ℝ) (V δ t : ℝ) : Prop :=
  (∀ i (z : ℤ), δ < |t*v i-z|) ∧ ∀ z : ℤ, δ < |t*V-z|

def Window {m : ℕ} (v : Fin (m+1) → ℝ) (V δ : ℝ) : Prop :=
  ∃ L R : ℝ, 0 ≤ L ∧ L < R ∧ ∀ t ∈ Set.Icc L R, Clears v V δ t

def IntervalTransfer : Prop :=
  ∀ (m : ℕ) (v : Fin (m+1) → ℝ) (M V c δ : ℝ),
    0 < M → M ≤ V → (∀ i, 0 ≤ v i ∧ v i ≤ M) → 0 ≤ δ → δ < 1/2 → δ < c →
    δ*M < (c-δ)*V → Seed v c → Window v V δ

def PointTransfer : Prop :=
  ∀ (m : ℕ) (v : Fin (m+1) → ℝ) (M V c δ : ℝ),
    0 < M → M ≤ V → (∀ i, 0 ≤ v i ∧ v i ≤ M) → 0 ≤ δ → δ < 1/2 → δ < c →
    δ*M < (c-δ)*V → Seed v c → ∃ t, 0 ≤ t ∧ Clears v V δ t

def IntervalSampling : Prop :=
  ∀ L R q : ℝ, 0 ≤ L → 0 < q → 1/q ≤ R-L →
    ∃ a : ℤ, 0 ≤ a ∧ (a : ℝ)/q ∈ Set.Icc L R

def FineGridTransfer : Prop :=
  ∀ (m : ℕ) (v : Fin (m+1) → ℝ) (M V c δ : ℝ),
    0 < M → M ≤ V → (∀ i, 0 ≤ v i ∧ v i ≤ M) → 0 ≤ δ → δ < 1/2 → δ < c →
    δ*M < (c-δ)*V → Seed v c →
    ∃ Q : ℝ, 0 < Q ∧ ∀ q ≥ Q, ∃ a : ℤ, 0 ≤ a ∧ Clears v V δ ((a : ℝ)/q)

def CircleTransfer : Prop :=
  ∀ (m : ℕ) (v : Fin (m+1) → ℝ) (M V c δ : ℝ),
    0 < M → M ≤ V → (∀ i, 0 ≤ v i ∧ v i ≤ M) → 0 ≤ δ → δ < 1/2 → δ < c →
    δ*M < (c-δ)*V → Seed v c →
    ∃ t : ℝ, 0 ≤ t ∧
      (∀ i, δ < dist ((t*v i : ℝ) : UnitAddCircle) 0) ∧
      δ < dist ((t*V : ℝ) : UnitAddCircle) 0

def PairSumTransfer : Prop :=
  ∀ (S : Set ℝ) (V s M t d δ : ℝ), s ∈ S → 0 < V+s → 0 ≤ t →
    (∀ w ∈ S, |w| ≤ M) → (∀ w ∈ S, ∀ z : ℤ, d ≤ |t*w-z|) →
    M/(2*(V+s)) ≤ d-δ →
    ∃ a : ℤ, 0 ≤ a ∧ ∀ w ∈ insert V S, ∀ z : ℤ, δ ≤ |((a : ℝ)/(V+s))*w-z|

end LemmaPilotLonelyRunner

open LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def ResidueFamily : Prop :=
  ∀ k : ℕ, ResidueCertificate (block (1018+35*k) 1 2 3 19) 2 35

def WitnessFamily : Prop :=
  ∀ k : ℕ, CircleWitness (block (1018+35*k) 1 2 3 19)

def NoShortGrid : Prop :=
  ∀ q : ℕ, 0 < q → q ≤ 19 → ∀ a : ℕ,
    ¬ ∀ v ∈ block 1018 1 2 3 19, 1/19 ≤
      dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def NoUniformGridBound : Prop :=
  ∀ B : ℕ, ∃ m : ℕ, 1018 ≤ m ∧ ∀ q : ℕ, 0 < q → q ≤ B → ∀ a : ℕ,
    ¬ ∀ v ∈ block m 1 2 3 19, 1/19 ≤
      dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0

def ShortGridCriterion : Prop :=
  ∀ m a b c d : ℕ,
    (∃ q n : ℕ, 0 < q ∧ q ≤ 19 ∧ ResidueCertificate (block m a b c d) n q) ↔
    ∃ q : ℕ, 15 ≤ q ∧ q ≤ 19 ∧ ∀ v ∈ block m a b c d, ¬ q ∣ v

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def AnchorFourteen : Prop :=
  ∀ L R m δ : ℝ, 0 < m → 0 ≤ δ → δ/m ≤ L → 13*R ≤ 1-2*δ → 1/m ≤ R-L →
    ∃ t ∈ Set.Icc L R, ∀ j : ℕ, j < 14 → ∀ z : ℤ, δ ≤ |t*(m+(j : ℝ))-z|

def FixedFreeWindow : Prop :=
  ∀ t ∈ Set.Icc ((1 : ℝ)/18) (1/17), ∀ v ∈ ([1,2,3,19] : List ℕ),
    (1 : ℝ)/19 ≤ dist ((t * (v : ℝ) : ℝ) : UnitAddCircle) 0

def FixedExtrasAllStarts : Prop :=
  ∀ m : ℕ, 1018 ≤ m → CircleWitness (block m 1 2 3 19)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def AnchoredSeed : Prop :=
  ∀ (m : ℕ) (extra : List ℕ) (L R c : ℝ),
    0 < m → 0 ≤ c → c/(m : ℝ) ≤ L → 13*R ≤ 1-2*c → 1/(m : ℝ) ≤ R-L →
    (∀ t ∈ Set.Icc L R, ∀ v ∈ extra, ∀ z : ℤ, c ≤ |t*(v : ℝ)-z|) →
    ∃ t : ℝ, 0 ≤ t ∧ ∀ v ∈ List.range' m 14 ++ extra, ∀ z : ℤ, c ≤ |t*(v : ℝ)-z|

def ListSlackTransfer : Prop :=
  ∀ (vs : List ℕ) (d : ℕ) (M c : ℝ), vs ≠ [] → 0 < M → M ≤ (d : ℝ) →
    (∀ v ∈ vs, (v : ℝ) ≤ M) → (1 : ℝ)/19 < c →
    M/19 < (c-1/19)*(d : ℝ) →
    (∃ t : ℝ, 0 ≤ t ∧ ∀ v ∈ vs, ∀ z : ℤ, c ≤ |t*(v : ℝ)-z|) →
    CircleWitness (vs ++ [d])

def BoundedThreeWindow : Prop :=
  ∀ (extra : List ℕ), (∀ v ∈ extra, 1 ≤ v ∧ v ≤ 16) →
    ∀ t ∈ Set.Icc ((1 : ℝ)/18) (1/17),
      ∀ v ∈ extra, ∀ z : ℤ, (1 : ℝ)/18 ≤ |t*(v : ℝ)-z|

def FarFourth : Prop :=
  ∀ (m a b c d : ℕ), 1018 ≤ m →
    (∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) → 18*(m+13) < d →
    CircleWitness (block m a b c d)

def EndpointCertificate (vs : List ℕ) : Prop :=
  ∃ w ∈ vs, ∃ a < 19*w, a % 19 = 1 ∧
    ∀ v ∈ vs, 19*w ≤ 19*((a*v)%(19*w)) ∧ 19*((a*v)%(19*w)) ≤ 18*(19*w)

def EndpointCriterion : Prop :=
  ∀ vs : List ℕ, vs ≠ [] → (∀ v ∈ vs, 0 < v) → (CircleWitness vs ↔ EndpointCertificate vs)

def BlockEndpointCriterion : Prop :=
  ∀ m a b c d : ℕ, 0 < m → 0 < a → 0 < b → 0 < c → 0 < d →
    (CircleWitness (block m a b c d) ↔ EndpointCertificate (block m a b c d))

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def AnchoredBlockWindow : Prop :=
  ∀ L R m δ ℓ : ℝ, 0 < m → 0 ≤ δ → δ/m ≤ L → 0 ≤ ℓ →
    13*R+(m+13)*ℓ ≤ 1-2*δ → 1/m ≤ R-ℓ-L →
    ∃ t : ℝ, L ≤ t ∧ t+ℓ ≤ R ∧
      ∀ s ∈ Set.Icc t (t+ℓ), ∀ j : ℕ, j < 14 → ∀ z : ℤ, δ ≤ |s*(m+(j : ℝ))-z|

def OnePhaseWindow : Prop :=
  ∀ x y δ : ℝ, 0 ≤ δ → δ ≤ 1/2 → x+2*δ ≤ y →
    ∃ s ∈ Set.Icc x y, ∀ z : ℤ, δ ≤ |s-z|

def LargestFourth : Prop :=
  ∀ (m a b c d : ℕ), 1018 ≤ m →
    (∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) → m+13 ≤ d →
    CircleWitness (block m a b c d)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def FastStrip : Prop :=
  ∀ m d : ℝ, 1018 ≤ m → 16*(m+13) ≤ 19*d →
    ∃ t ∈ Set.Icc ((1:ℝ)/19) (9/152),
      (∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|) ∧
      ∀ z : ℤ, (1:ℝ)/19 ≤ |t*d-z|

def ModerateFourthBand : Prop :=
  ∀ m d : ℝ, 1018 ≤ m → 200 ≤ d → 19*d ≤ 16*(m+13) →
    ∃ L R : ℝ, ∃ k : ℕ, (1:ℝ)/19 ≤ L ∧ R ≤ 9/152 ∧ 1/m ≤ R-L ∧
      ((k : ℝ)+1/19)/d ≤ L ∧ R ≤ ((k : ℝ)+18/19)/d

def SmallFourthBand : Prop :=
  ∀ d : ℕ, 0 < d → d < 200 → d ≠ 18 →
    ∃ L R : ℝ, ∃ k : ℕ, (1:ℝ)/19 ≤ L ∧ R ≤ 9/152 ∧ 1/1018 ≤ R-L ∧
      ((k : ℝ)+1/19)/(d : ℝ) ≤ L ∧ R ≤ ((k : ℝ)+18/19)/(d : ℝ)

def ExceptionalFourthCertificate : Prop :=
  ∀ m a b c : ℕ, 1018 ≤ m → m < 1368 → (∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) →
    ∃ n q : ℕ, ResidueCertificate (block m a b c 18) n q

def BoundedThreeAnyFourth : Prop :=
  ∀ m a b c d : ℕ, 1018 ≤ m → (∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) → 0 < d →
    CircleWitness (block m a b c d)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def OutsideBoundedThreeProbe : Prop := EndpointCertificate (block 1018 1 20 37 100000)

def OutsideBoundedThreeWitness : Prop := CircleWitness (block 1018 1 20 37 100000)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

def CommonStripBarrier : Prop :=
  ∀ t ∈ Set.Icc ((1:ℝ)/19) (9/152),
    ¬ ((1:ℝ)/19 ≤ |17*t-1| ∧ (1:ℝ)/19 ≤ |18*t-1| ∧ (1:ℝ)/19 ≤ |19*t-1|)

end LemmaPilotLonelyRunner


namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def StripClearance (P : ℕ → Prop) : Prop :=
  ∀ v, P v → ∀ t ∈ Set.Icc ((1:ℝ)/19) (9/152), ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(v : ℝ)-z|

def StripException (P : ℕ → Prop) : Prop :=
  ∀ m a b c : ℕ, 1018 ≤ m → m < 1368 → (∀ v ∈ [a,b,c], P v) →
    CircleWitness (block m a b c 18)

def StripAnyFourth (P : ℕ → Prop) : Prop :=
  ∀ m a b c d : ℕ, 1018 ≤ m → (∀ v ∈ [a,b,c], P v) → 0 < d →
    CircleWitness (block m a b c d)

def FourthCaseGeometry : Prop :=
  ∀ P : ℕ → Prop, StripClearance P → StripException P → StripAnyFourth P

def WideStripClearance : Prop := StripClearance LonelyRunner.WiderExtras.StripSpeed

def WideStripException : Prop := StripException LonelyRunner.WiderExtras.StripSpeed

def WideStripAnyFourth : Prop := StripAnyFourth LonelyRunner.WiderExtras.StripSpeed

theorem strip_clearance_wide : WideStripClearance := by
  intro v hv t ht z
  have ht0 : 0 ≤ t := (by norm_num : (0:ℝ) ≤ 1/19).trans ht.1
  rcases hv with ⟨hl,hr⟩ | ⟨hl,hr⟩
  · have hlR : (1 : ℝ) ≤ v := by exact_mod_cast hl
    have hrR : (v : ℝ) ≤ 16 := by exact_mod_cast hr
    have hlo := mul_le_mul ht.1 hlR (by norm_num) ht0
    have hhi := mul_le_mul ht.2 hrR (Nat.cast_nonneg v) (by norm_num : (0:ℝ) ≤ 9/152)
    exact LonelyRunner.GridSampling.clears_band (k := 0) (by norm_num at *; linarith)
      (by norm_num at *; linarith) z
  · have hlR : (20 : ℝ) ≤ v := by exact_mod_cast hl
    have hrR : (v : ℝ) ≤ 32 := by exact_mod_cast hr
    have hlo := mul_le_mul ht.1 hlR (by norm_num) ht0
    have hhi := mul_le_mul ht.2 hrR (Nat.cast_nonneg v) (by norm_num : (0:ℝ) ≤ 9/152)
    exact LonelyRunner.GridSampling.clears_band (k := 1) (by norm_num at *; linarith)
      (by norm_num at *; linarith) z

theorem strip_transfer (anchor : AnchorFourteen) (fast : FastStrip)
    (moderate : ModerateFourthBand) (small : SmallFourthBand) (P : ℕ → Prop)
    (strip : StripClearance P) (exceptional : StripException P) : StripAnyFourth P := by
  intro m a b c d hm hsmall hd
  have hmR : (1018 : ℝ) ≤ m := by exact_mod_cast hm
  have hmP : (0 : ℝ) < m := by linarith
  have hdP : (0 : ℝ) < d := by exact_mod_cast hd
  have hmI : 1/(m : ℝ) ≤ 1/1018 := (div_le_iff₀ hmP).2 (by linarith)
  have assemble (t : ℝ) (ht : t ∈ Set.Icc ((1:ℝ)/19) (9/152))
      (hblock : ∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|)
      (hfourth : ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(d : ℝ)-z|) :
      LonelyRunner.ConsecutiveGridCertificate.CircleWitness
        (LonelyRunner.ConsecutiveGridCertificate.block m a b c d) := by
    refine ⟨t, (by norm_num : (0:ℝ) ≤ 1/19).trans ht.1, ?_⟩
    intro v hv
    rw [dist_zero_right, UnitAddCircle.norm_eq]
    change v ∈ List.range' m 14 ++ [a,b,c,d] at hv
    rcases List.mem_append.1 hv with hv | hv
    · obtain ⟨j, hj, rfl⟩ := List.mem_range'.1 hv
      push_cast
      simpa using hblock j hj (round (t*(m+j)))
    · have hv' : v ∈ [a,b,c] ++ [d] := hv
      rcases List.mem_append.1 hv' with h | h
      · exact strip v (hsmall v h) t ht (round (t*(v : ℝ)))
      · have he : v = d := by simpa using h
        subst v
        exact hfourth _
  have fromBand (L R : ℝ) (k : ℕ) (hL : 1/19 ≤ L) (hR : R ≤ 9/152)
      (hw : 1/(m : ℝ) ≤ R-L) (hl : ((k : ℝ)+1/19)/(d : ℝ) ≤ L)
      (hr : R ≤ ((k : ℝ)+18/19)/(d : ℝ)) :
      LonelyRunner.ConsecutiveGridCertificate.CircleWitness
        (LonelyRunner.ConsecutiveGridCertificate.block m a b c d) := by
    obtain ⟨t, ht, hblock⟩ := anchor L R m (1/19) hmP (by norm_num)
      (((div_le_iff₀ hmP).2 (by linarith [hmR])).trans hL) (by linarith) hw
    refine assemble t ⟨hL.trans ht.1, ht.2.trans hR⟩ hblock ?_
    intro z
    apply LonelyRunner.GridSampling.clears_band (k := k)
    · exact (div_le_iff₀ hdP).1 (hl.trans ht.1)
    · have h := (le_div_iff₀ hdP).1 (ht.2.trans hr)
      push_cast
      linarith
  by_cases hfast : 16*((m : ℝ)+13) ≤ 19*(d : ℝ)
  · obtain ⟨t, ht, hb, hf⟩ := fast m d hmR hfast
    exact assemble t ht hb hf
  by_cases hmod : 200 ≤ d
  · have hmodR : (200 : ℝ) ≤ d := by exact_mod_cast hmod
    obtain ⟨L, R, k, hL, hR, hw, hl, hr⟩ := moderate m d hmR hmodR (le_of_lt (not_le.mp hfast))
    exact fromBand L R k hL hR hw hl hr
  by_cases hex : d = 18
  · subst d
    by_cases hlarge : 1368 ≤ m
    · have hlargeR : (1368 : ℝ) ≤ m := by exact_mod_cast hlarge
      apply fromBand (10/171) (9/152) 1 (by norm_num) (by norm_num) _ (by norm_num) (by norm_num)
      apply (div_le_iff₀ hmP).2
      linarith
    · exact exceptional m a b c hm (not_le.mp hlarge) hsmall
  · obtain ⟨L, R, k, hL, hR, hw, hl, hr⟩ := small d hd (not_le.mp hmod) hex
    exact fromBand L R k hL hR (hmI.trans hw) hl hr

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.WiderExtras

/-- Exact classification of positive integer speeds clearing the entire strip. -/
theorem full_strip_iff (v : ℕ) :
    FullStripSpeed v ↔
      ∀ t ∈ Set.Icc ((1:ℝ)/19) (9/152), ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(v : ℝ)-z| := by
  constructor
  · intro hv t ht z
    let k := (v-1)/19
    have hlNat : 19*k+1 ≤ v := by dsimp [k]; have := hv.1; omega
    have hhiNat : 9*v ≤ 8*(19*k+18) := hv.2.2
    have hlR : 19*(k : ℝ)+1 ≤ v := by exact_mod_cast hlNat
    have hhR : 9*(v : ℝ) ≤ 8*(19*(k : ℝ)+18) := by exact_mod_cast hhiNat
    have hlo := mul_le_mul_of_nonneg_right ht.1 (Nat.cast_nonneg v : (0:ℝ) ≤ v)
    have hhi := mul_le_mul_of_nonneg_right ht.2 (Nat.cast_nonneg v : (0:ℝ) ≤ v)
    apply LonelyRunner.GridSampling.clears_band (k := (k : ℤ)) _ _ z <;>
      push_cast <;> linarith
  · intro h
    have hLeft : (1:ℝ)/19 ∈ Set.Icc ((1:ℝ)/19) (9/152) :=
      ⟨le_rfl, by norm_num⟩
    have hRight : (9:ℝ)/152 ∈ Set.Icc ((1:ℝ)/19) (9/152) :=
      ⟨by norm_num, le_rfl⟩
    have hv : 0 < v := by
      by_contra! hn
      have he : v = 0 := by omega
      have hz := h _ hLeft 0
      norm_num [he] at hz
    have hvR : (0:ℝ) < v := by exact_mod_cast hv
    let k := (v-1)/19
    have hklo : 19*k+1 ≤ v := by dsimp [k]; omega
    have hkhi : v ≤ 19*(k+1) := by dsimp [k]; omega
    have hlR : 19*(k : ℝ)+1 ≤ v := by exact_mod_cast hklo
    have hhR : (v : ℝ) ≤ 19*((k : ℝ)+1) := by exact_mod_cast hkhi
    let atNext := ((k : ℝ)+1)/(v : ℝ)
    have hnextL : (1:ℝ)/19 ≤ atNext := (le_div_iff₀ hvR).2 (by linarith)
    have hnextR : (9:ℝ)/152 < atNext := by
      by_contra! hn
      have hx := h atNext ⟨hnextL, hn⟩ ((k : ℤ)+1)
      have he : atNext*(v : ℝ) = (k : ℝ)+1 := div_mul_cancel₀ _ hvR.ne'
      rw [he] at hx
      push_cast at hx
      norm_num at hx
    have hband : (9:ℝ)/152*(v : ℝ) < (k : ℝ)+1 := (lt_div_iff₀ hvR).1 hnextR
    have hUpper := h _ hRight ((k : ℤ)+1)
    push_cast at hUpper
    rw [abs_of_neg (sub_neg.mpr hband)] at hUpper
    have hr : 9*(v : ℝ) ≤ 8*(19*(k : ℝ)+18) := by linarith
    have hrN : 9*v ≤ 8*(19*k+18) := by exact_mod_cast hr
    have hlimit : v < 137 := by
      by_contra! hn
      have hnR : (137:ℝ) ≤ v := by exact_mod_cast hn
      linarith
    have h134 : v ≤ 134 := by
      by_contra! hn
      have he : v = 135 ∨ v = 136 := by omega
      rcases he with rfl | rfl <;> norm_num [k] at hrN
    exact ⟨hv,h134,hrN⟩

def FullStripClearance : Prop := StripClearance FullStripSpeed
def FullStripException : Prop := StripException FullStripSpeed
def FullStripAnyFourth : Prop := StripAnyFourth FullStripSpeed

def FullStripClassification : Prop :=
  ∀ v : ℕ, FullStripSpeed v ↔
    (∀ t ∈ Set.Icc ((1:ℝ)/19) (9/152), ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(v : ℝ)-z|)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def ShiftedStripClearance : Prop :=
  ∀ v, LonelyRunner.ShiftedStrip.Compatible v → ∀ t ∈ Set.Icc ((20:ℝ)/361) (9/152),
    ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(v : ℝ)-z|

def ShiftedFast : Prop :=
  ∀ m d : ℝ, 1018 ≤ m → 16*(m+13) ≤ 19*d →
    ∃ t ∈ Set.Icc ((20:ℝ)/361) (9/152),
      (∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|) ∧
      ∀ z : ℤ, (1:ℝ)/19 ≤ |t*d-z|

def ShiftedModerate : Prop :=
  ∀ m d : ℝ, 1018 ≤ m → 400 ≤ d → 19*d ≤ 16*(m+13) →
    ∃ L R : ℝ, ∃ k : ℕ, (20:ℝ)/361 ≤ L ∧ R ≤ 9/152 ∧ 1/m ≤ R-L ∧
      ((k : ℝ)+1/19)/d ≤ L ∧ R ≤ ((k : ℝ)+18/19)/d

def ShiftedSmall : Prop :=
  ∀ d : ℕ, 0 < d → d < 400 →
    ∃ L R : ℝ, ∃ k : ℕ, (20:ℝ)/361 ≤ L ∧ R ≤ 9/152 ∧ 1/3069 ≤ R-L ∧
      ((k : ℝ)+1/19)/(d : ℝ) ≤ L ∧ R ≤ ((k : ℝ)+18/19)/(d : ℝ)

def ShiftedAnyFourth : Prop :=
  ∀ m a b c d : ℕ, 3069 ≤ m → (∀ v ∈ [a,b,c], LonelyRunner.ShiftedStrip.Compatible v) →
    0 < d → CircleWitness (block m a b c d)

def ShiftedEarlyCertificate : Prop := EndpointCertificate (block 1018 19 38 57 17)
def ShiftedEarlyWitness : Prop := CircleWitness (block 1018 19 38 57 17)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

def CollapsedRegimes : Prop :=
  ∀ k m : ℕ, 10 ≤ k → k ≤ 12 → Nat.Prime (k+1) → 8 ≤ m → m ≤ 9 → m ≤ k-2 →
    (k=10 ∧ m=8) ∨ (k=12 ∧ (m=8 ∨ m=9))

def ModularToCircleAtDenominator : Prop :=
  ∀ p a q v : ℕ, 0 < p → 0 < q →
    q ≤ p*((a*v)%q) → p*((a*v)%q) ≤ (p-1)*q →
    (1:ℝ)/(p : ℝ) ≤ dist ((((a : ℝ)/q)*(v : ℝ) : ℝ) : UnitAddCircle) 0

def SingletonMaximalPrimeShell : Prop :=
  ∀ (p m : ℕ) (z : Fin m → ℕ) (i₀ : Fin m),
    Nat.Prime p → m < p-1 → 0 < z i₀ → p ∣ z i₀ →
    (∀ i, z i ≤ z i₀) → (∀ i, p ∣ z i → i = i₀) →
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/(p : ℝ) ≤
      dist ((t*(z i : ℝ) : ℝ) : UnitAddCircle) 0

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

def BoundedPrimeShell : Prop :=
  ∀ (p m V : ℕ) (z : Fin m → ℕ), Nat.Prime p → 0 < V →
    (∀ i, p ∣ z i → V ≤ z i ∧ z i ≤ (p-1)*V) →
    (∀ i, ¬ p ∣ z i → z i ≤ 2*V) →
    (∑ i ∈ Finset.univ.filter (fun i => ¬ p ∣ z i), if z i ≤ V then 1 else 2) < p-1 →
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/(p : ℝ) ≤
      dist ((t*(z i : ℝ) : ℝ) : UnitAddCircle) 0

end LemmaPilotLonelyRunner

namespace LemmaPilotFit
set_option linter.defProp false

def node_0 : BoundedPrimeShell := by
  exact ((fun p m V z hp hV => LonelyRunner.CollapsedPrimeShell.bounded_shell hp hV z : BoundedPrimeShell))
def export_witness : BoundedPrimeShell := node_0
end LemmaPilotFit
#print axioms LemmaPilotFit.node_0
#print axioms LemmaPilotFit.export_witness
