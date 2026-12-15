import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega

/-!
# Maximal halving blocks for Collatz

Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

OpenAI Codex assisted with drafting and formalization.
Run in the Left to Solve Codespace with `lake env lean CollatzHalvingBlocks.lean`.
-/

namespace CollatzFoundations

def ordinary (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

def orbit (n : ℕ) : ℕ → ℕ
  | 0 => n
  | k + 1 => ordinary (orbit n k)

private theorem orbit_pos (n k : ℕ) (hn : 0 < n) : 0 < orbit n k := by
  induction k with
  | zero => exact hn
  | succ k ih =>
    change 0 < ordinary (orbit n k)
    unfold ordinary
    split <;> omega

private theorem orbit_add (n i j : ℕ) :
    orbit n (i + j) = orbit (orbit n i) j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change ordinary (orbit n (i + j)) = ordinary (orbit (orbit n i) j)
    rw [ih]

/-- The ordinary eventual descent criterion, with the positive seed explicit. -/
theorem eventual_descent_iff :
    (∀ n : ℕ, 1 < n → ∃ k : ℕ, 0 < k ∧ orbit n k < n) ↔
      ∀ n : ℕ, 0 < n → ∃ k : ℕ, orbit n k = 1 := by
  constructor
  · intro descent n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      by_cases hOne : n = 1
      · exact ⟨0, hOne⟩
      · obtain ⟨i, _, hi⟩ := descent n (by omega)
        obtain ⟨j, hj⟩ := ih (orbit n i) hi (orbit_pos n i hn)
        exact ⟨i + j, (orbit_add n i j).trans hj⟩
  · intro reaches n hn
    obtain ⟨k, hk⟩ := reaches n (by omega)
    cases k with
    | zero => change n = 1 at hk; omega
    | succ k => exact ⟨k + 1, by omega, by rw [hk]; exact hn⟩

/-- Two successive halvings after the initial odd step give three-step descent. -/
theorem descent_mod_four_one (q : ℕ) (hq : 0 < q) :
    orbit (4 * q + 1) 3 < 4 * q + 1 := by
  have h₁ : ordinary (4 * q + 1) = 4 * (3 * q + 1) := by
    simp only [ordinary, if_neg (show (4 * q + 1) % 2 ≠ 0 by omega)]
    omega
  have h₂ : ordinary (4 * (3 * q + 1)) = 2 * (3 * q + 1) := by
    simp only [ordinary, if_pos (show (4 * (3 * q + 1)) % 2 = 0 by omega)]
    omega
  have h₃ : ordinary (2 * (3 * q + 1)) = 3 * q + 1 := by
    simp only [ordinary, if_pos (show (2 * (3 * q + 1)) % 2 = 0 by omega)]
    omega
  change ordinary (ordinary (ordinary (4 * q + 1))) < 4 * q + 1
  rw [h₁, h₂, h₃]
  omega

private theorem odd_pair (x : ℕ) (hx : x % 2 = 1) :
    orbit x 2 + 1 = 3 * (x + 1) / 2 := by
  simp only [orbit, ordinary]
  simp [show x % 2 ≠ 0 by omega, show (3 * x + 1) % 2 = 0 by omega]
  omega

private theorem odd_run (x r u : ℕ) (hx : x + 1 = 2 ^ r * u) :
    orbit x (2 * r) + 1 = 3 ^ r * u := by
  induction r generalizing x u with
  | zero => simpa [orbit] using hx
  | succ r ih =>
    have hfactor : x + 1 = 2 * (2 ^ r * u) := by
      calc
        x + 1 = 2 ^ (r + 1) * u := hx
        _ = 2 * (2 ^ r * u) := by rw [pow_succ]; ring
    have hnext : orbit x 2 + 1 = 2 ^ r * (3 * u) := by
      rw [odd_pair x (by omega), hfactor]
      rw [show 2 ^ r * (3 * u) = 3 * (2 ^ r * u) by ring]
      omega
    rw [show 2 * (r + 1) = 2 + 2 * r by omega, orbit_add, ih _ _ hnext, pow_succ]
    ring

/-- The paired odd step and first halving repeat exactly `r` times. The first
`r - 1` pairs end at an odd state when `r > 0`, and the last pair ends at an even state. -/
theorem shortcut_odd_run_parities (x r u : ℕ) (hx : x + 1 = 2 ^ r * u)
    (hu : u % 2 = 1) :
    (∀ t : ℕ, t < r → orbit x (2 * t) % 2 = 1) ∧
      orbit x (2 * r) % 2 = 0 := by
  constructor
  · intro t ht
    have hpow : 2 ^ t * 2 ^ (r - t) = 2 ^ r := by
      rw [← pow_add, show t + (r - t) = r by omega]
    have hfactor : x + 1 = 2 ^ t * (2 ^ (r - t) * u) := by
      rw [← Nat.mul_assoc, hpow]
      exact hx
    have h := odd_run x t _ hfactor
    obtain ⟨d, hd⟩ : ∃ d : ℕ, r - t = d + 1 := ⟨r - t - 1, by omega⟩
    rw [hd, pow_succ, show 3 ^ t * (2 ^ d * 2 * u) = 2 * (3 ^ t * 2 ^ d * u) by ring] at h
    omega
  · have hp : ∀ t : ℕ, 3 ^ t % 2 = 1 := by
      intro t
      induction t with
      | zero => decide
      | succ t ih => rw [pow_succ, Nat.mul_mod, ih]
    have h := odd_run x r u hx
    have hm : (3 ^ r * u) % 2 = 1 := by
      rw [Nat.mul_mod, hp r, hu]
    omega

private theorem even_run (s v : ℕ) : orbit (2 ^ s * v) s = v := by
  induction s with
  | zero => simp [orbit]
  | succ s ih =>
    have hfactor : 2 ^ (s + 1) * v = 2 * (2 ^ s * v) := by rw [pow_succ]; ring
    have hstep : orbit (2 ^ (s + 1) * v) 1 = 2 ^ s * v := by
      rw [hfactor]
      simp [orbit, ordinary]
    calc
      orbit (2 ^ (s + 1) * v) (s + 1) = orbit (2 ^ (s + 1) * v) (1 + s) := by
        rw [Nat.add_comm 1 s]
      _ = orbit (orbit (2 ^ (s + 1) * v) 1) s := orbit_add _ _ _
      _ = v := by rwa [hstep]

/-- `x + 1 = 2 ^ r * u` and `3 ^ r * u - 1 = 2 ^ s * v` give the block endpoint.
Odd `u` and `v` give the maximal runs, as in `shortcut_odd_run_parities`. -/
theorem block_endpoint (x r u s v : ℕ) (hx : x + 1 = 2 ^ r * u)
    (hcontract : 3 ^ r * u = 2 ^ s * v + 1) :
    orbit x (2 * r + s) = v := by
  have hrun := odd_run x r u hx
  have hend : orbit x (2 * r) = 2 ^ s * v := by omega
  rw [orbit_add, hend, even_run]

end CollatzFoundations

#print axioms CollatzFoundations.eventual_descent_iff
#print axioms CollatzFoundations.descent_mod_four_one
#print axioms CollatzFoundations.shortcut_odd_run_parities
#print axioms CollatzFoundations.block_endpoint
