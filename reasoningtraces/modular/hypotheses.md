# Hypotheses and parent reductions

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

[Modular catalogue](README.md)

The cited graph gives each obligation’s exact statement and scope.

### Unconditional exclusion of (3,4,11) with every placement

`3_4_11` · preprint proof claim lean open

[Original Beal dependency graph](../beal/graph.json)

### Unconditional exclusion of (3,5,11) with every placement

`3_5_11` · open

[Original Beal dependency graph](../beal/graph.json)

### Unconditional exclusion of (3,5,7) with every placement

`3_5_7` · preprint proof claim lean open

[Original Beal dependency graph](../beal/graph.json)

### OMA.R_BealConjecture_beal_conjecture_R1_H1_R2.H1

`BealConjecture.beal_conjecture.R1.H1.R2.H1` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ p a b c : ℕ, p.Prime → 5 ≤ p → 0 < a → 0 < b → 0 < c → a.Coprime b → (p ∣ a * b * c ∨ (¬ (2 * p + 1).Prime ∧ ¬ (4 * p + 1).Prime ∧ ¬ (8 * p + 1).Prime ∧ ¬ (10 * p + 1).Prime ∧ ¬ (14 * p + 1).Prime ∧ ¬ (16 * p + 1).Prime)) → a ^ p + b ^ p ≠ c ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H1_R2.H2

`BealConjecture.beal_conjecture.R1.H1.R2.H2` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ (p : ℕ) (a b c : ℤ), p.Prime → 5 ≤ p → a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ p + b ^ p = c ^ 3 → ∃ q : ℕ, q.Prime ∧ (q : ℤ) ∣ a ∧ (q : ℤ) ∣ b ∧ (q : ℤ) ∣ c
```

### Signed (3,3,p) parent hypothesis

`BealConjecture.beal_conjecture.R1.H1.R2.H3` · preprint proof claim lean open

[Original Beal dependency graph](../beal/graph.json)

### OMA.R_BealConjecture_beal_conjecture_R1_H1_R2_H3_R1.H1

`BealConjecture.beal_conjecture.R1.H1.R2.H3.R1.H1` · open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ p a b t : ℕ, p.Prime → 5 ≤ p → 0 < a → 7 ≤ b → 0 < t → t ≠ a ^ p → a.Coprime b → t.Coprime b → ¬ 3 ∣ a → ¬ 3 ∣ b → b % 6 = 1 → Odd b → (∀ q : ℕ, q.Prime → q ∣ b → q % 6 = 1) → ((Even a ∧ t % 4 = 2 ∧ 2 ^ p ∣ a ^ p ∧ 32 ∣ a ^ p) ∨ (Odd a ∧ Odd t)) → 4 * b ^ p ≠ a ^ (2 * p) + 3 * t ^ 2
```

### OMA.R_BealConjecture_beal_conjecture_R1_H1_R2_H3_R1.H2

`BealConjecture.beal_conjecture.R1.H1.R2.H3.R1.H2` · open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ p a b t : ℕ, p.Prime → 5 ≤ p → 0 < a → 7 ≤ b → 0 < t → t ≠ 3 ^ (p - 1) * a ^ p → a.Coprime b → t.Coprime b → ¬ 3 ∣ b → ¬ 3 ∣ t → b % 6 = 1 → Odd b → (∀ q : ℕ, q.Prime → q ∣ b → q % 6 = 1) → ((Even a ∧ t % 4 = 2 ∧ 2 ^ p ∣ a ^ p ∧ 32 ∣ a ^ p) ∨ (Odd a ∧ Odd t)) → 4 * b ^ p ≠ 3 ^ (2 * p - 3) * a ^ (2 * p) + t ^ 2
```

### OMA.R_BealConjecture_beal_conjecture_R1_H1_R2.H4

`BealConjecture.beal_conjecture.R1.H1.R2.H4` · open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {A B C x y z : ℕ}, A ≠ 0 → B ≠ 0 → C ≠ 0 → (2 < x ∧ x.Prime) → (2 < y ∧ y.Prime) → (2 < z ∧ z.Prime) → ¬ (x = y ∧ (z = x ∨ z = 3 ∨ x = 3)) → ¬ (x = z ∧ (y = 3 ∨ x = 3)) → ¬ (y = z ∧ (x = 3 ∨ y = 3)) → A ^ x + B ^ y = C ^ z → ∃ p : ℕ, p.Prime ∧ p ∣ A ∧ p ∣ B ∧ p ∣ C
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1.H1

`BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1` · open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {p q a b w : ℕ}, p.Prime → q.Prime → 2 < p → p ≤ q → 0 < a → 0 < b → 2 ≤ w → a.Coprime b → a.Coprime w → b.Coprime w → ((2 ∣ w ∧ a % 2 = 1 ∧ b % 2 = 1 ∧ (a + b) % 8 = 0 ∧ 16 ∣ a ^ p + b ^ q) ∨ (2 ∣ a ∧ b % 2 = 1 ∧ w % 2 = 1 ∧ b % 8 = 1 ∧ 8 ∣ a ^ p) ∨ (2 ∣ b ∧ a % 2 = 1 ∧ w % 2 = 1 ∧ a % 8 = 1 ∧ 8 ∣ b ^ q)) → a ^ p + b ^ q ≠ w ^ 4
```

[BealComponents.Registered.ParentModulo16.H1](beal-components.md#module-bd964cea1287e451)

### Even right base: exclude the forced modular relationship between the odd bases.

`BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1.H1` · open in cited evidence

[Original Beal dependency graph](../beal/graph.json)

```lean
def H1 : Prop :=
  ∀ {p q a b w : ℕ}, p.Prime → q.Prime → 2 < p → p ≤ q →
    0 < a → 0 < b → 2 ≤ w →
    a.Coprime b → a.Coprime w → b.Coprime w →
    (2 ∣ w ∧ a % 2 = 1 ∧ b % 2 = 1 ∧ (a + b) % 8 = 0 ∧ 16 ∣ a ^ p + b ^ q) →
    b % 16 = (16 - (a % 16) ^ ((p % 4) * (q % 4)) % 16) % 16 →
    a ^ p + b ^ q ≠ w ^ 4
```

Used by `BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1` (required hypothesis)

[BealComponents.Registered.Modulo16.H1](beal-components.md#module-961bdba12229df0f)

[Local Residue Certificates for Mixed Beal Signatures](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) · [BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1: three modulo-16 signatures](https://github.com/lefttosolve2/open-math-agents/pull/291799)

### Even left base a: exclude the case b ≡ 1 mod 16, with b ≡ 9 in the specified cubic exception.

`BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1.H2` · open in cited evidence

[Original Beal dependency graph](../beal/graph.json)

```lean
def H2 : Prop :=
  ∀ {p q a b w : ℕ}, p.Prime → q.Prime → 2 < p → p ≤ q →
    0 < a → 0 < b → 2 ≤ w →
    a.Coprime b → a.Coprime w → b.Coprime w →
    (2 ∣ a ∧ b % 2 = 1 ∧ w % 2 = 1 ∧ b % 8 = 1 ∧ 8 ∣ a ^ p) →
    (((4 ≤ p ∨ a % 4 = 0) ∧ b % 16 = 1) ∨ (p = 3 ∧ a % 4 = 2 ∧ b % 16 = 9)) →
    a ^ p + b ^ q ≠ w ^ 4
```

Used by `BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1` (required hypothesis)

[BealComponents.Registered.Modulo16.H2](beal-components.md#module-540aa81a338be3c7)

[Local Residue Certificates for Mixed Beal Signatures](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) · [BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1: three modulo-16 signatures](https://github.com/lefttosolve2/open-math-agents/pull/291799)

### Even left base b: exclude the symmetric cases for a.

`BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1.H3` · open in cited evidence

[Original Beal dependency graph](../beal/graph.json)

```lean
def H3 : Prop :=
  ∀ {p q a b w : ℕ}, p.Prime → q.Prime → 2 < p → p ≤ q →
    0 < a → 0 < b → 2 ≤ w →
    a.Coprime b → a.Coprime w → b.Coprime w →
    (2 ∣ b ∧ a % 2 = 1 ∧ w % 2 = 1 ∧ a % 8 = 1 ∧ 8 ∣ b ^ q) →
    (((4 ≤ q ∨ b % 4 = 0) ∧ a % 16 = 1) ∨ (q = 3 ∧ b % 4 = 2 ∧ a % 16 = 9)) →
    a ^ p + b ^ q ≠ w ^ 4
```

Used by `BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1` (required hypothesis)

[BealComponents.Registered.Modulo16.H3](beal-components.md#module-c4241e946fa06e05)

[Local Residue Certificates for Mixed Beal Signatures](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) · [BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1: three modulo-16 signatures](https://github.com/lefttosolve2/open-math-agents/pull/291799)

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1.H2

`BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H2` · open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {r s x y w : ℕ}, r.Prime → s.Prime → 2 < r → 2 < s → 2 ≤ x → 0 < y → 0 < w → x.Coprime y → x.Coprime w → y.Coprime w → ((2 ∣ x ∧ y % 2 = 1 ∧ w % 2 = 1 ∧ y % 8 = 7 ∧ 8 ∣ x ^ r) ∨ (2 ∣ y ∧ x % 2 = 1 ∧ w % 2 = 1 ∧ x % 8 = 1 ∧ 9 ≤ x ∧ 8 ∣ y ^ s) ∨ (2 ∣ w ∧ x % 2 = 1 ∧ y % 2 = 1 ∧ x % 8 = y % 8 ∧ 16 ∣ w ^ 4)) → x ^ r ≠ y ^ s + w ^ 4
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H2_R1_H1_R1_H1_R1.H1

`BealConjecture.beal_conjecture.R1.H2.R2.H2.R1.H1.R1.H1.R1.H1` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {a b p : ℕ}, 1 < a → a < b → a.Coprime b → a.Coprime 17 → b.Coprime 17 → ((2 ∣ a ∧ b % 2 = 1) ∨ (2 ∣ b ∧ a % 2 = 1)) → p.Prime → 1801 ≤ p → p % 360 = 1 → a ^ 4 + b ^ 4 ≠ 17 ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H2_R1_H1_R1_H1_R1.H2

`BealConjecture.beal_conjecture.R1.H2.R2.H2.R1.H1.R1.H1.R1.H2` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {a b s t p q e : ℕ}, 1 < a → a < b → 0 < s → s < t → a.Coprime b → s.Coprime t → a.Coprime q → b.Coprime q → ((2 ∣ a ∧ b % 2 = 1) ∨ (2 ∣ b ∧ a % 2 = 1)) → ((2 ∣ s ∧ t % 2 = 1) ∨ (2 ∣ t ∧ s % 2 = 1)) → p.Prime → 7 ≤ p → (p % 8 = 1 ∨ p % 8 = 7) → (p % 4 = 1 ∨ 5 ∣ a * b) → q.Prime → 17 ≤ q → q % 16 = 1 → e % 2 = 1 → 97 ≤ q ^ e → s ^ 4 + t ^ 4 = q ^ e → (p % 36 = 1 → (t ^ 2 ≡ 4 * s ^ 2 [MOD 181] ∨ s ^ 2 ≡ 4 * t ^ 2 [MOD 181]) → p % 180 = 1) → a ^ 4 + b ^ 4 ≠ (q ^ e) ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H2_R1_H1_R1_H2_R1.H1

`BealConjecture.beal_conjecture.R1.H2.R2.H2.R1.H1.R1.H2.R1.H1` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {a b s t p : ℕ}, 1 < a → a < b → 0 < s → s < t → a.Coprime b → s.Coprime t → a.Coprime (s ^ 4 + t ^ 4) → b.Coprime (s ^ 4 + t ^ 4) → ((2 ∣ a ∧ b % 2 = 1) ∨ (2 ∣ b ∧ a % 2 = 1)) → ((2 ∣ s ∧ t % 2 = 1) ∨ (2 ∣ t ∧ s % 2 = 1)) → p.Prime → 5 ≤ p → (p % 4 = 1 ∨ 5 ∣ a * b) → 697 ≤ s ^ 4 + t ^ 4 → 17 ∣ s ^ 4 + t ^ 4 → (s ^ 4 + t ^ 4) % 16 = 1 → (¬ ∃ m : ℕ, s ^ 4 + t ^ 4 = m ^ 2) → (∀ q : ℕ, q.Prime → q ∣ s ^ 4 + t ^ 4 → 17 ≤ q ∧ q % 8 = 1) → (∃ q : ℕ, q.Prime ∧ 41 ≤ q ∧ q % 8 = 1 ∧ q ∣ s ^ 4 + t ^ 4) → a ^ 4 + b ^ 4 ≠ (s ^ 4 + t ^ 4) ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H2_R1_H1_R1_H2_R1.H2

`BealConjecture.beal_conjecture.R1.H2.R2.H2.R1.H1.R1.H2.R1.H2` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {a b s t p : ℕ}, 1 < a → a < b → 0 < s → s < t → a.Coprime b → s.Coprime t → a.Coprime (s ^ 4 + t ^ 4) → b.Coprime (s ^ 4 + t ^ 4) → ((2 ∣ a ∧ b % 2 = 1) ∨ (2 ∣ b ∧ a % 2 = 1)) → ((2 ∣ s ∧ t % 2 = 1) ∨ (2 ∣ t ∧ s % 2 = 1)) → p.Prime → 5 ≤ p → (p % 4 = 1 ∨ 5 ∣ a * b) → 2993 ≤ s ^ 4 + t ^ 4 → ¬ 17 ∣ s ^ 4 + t ^ 4 → (s ^ 4 + t ^ 4) % 16 = 1 → (¬ ∃ m : ℕ, s ^ 4 + t ^ 4 = m ^ 2) → (∀ q : ℕ, q.Prime → q ∣ s ^ 4 + t ^ 4 → 41 ≤ q ∧ q % 8 = 1) → (∃ q r : ℕ, q.Prime ∧ r.Prime ∧ 41 ≤ q ∧ 73 ≤ r ∧ q < r ∧ q ∣ s ^ 4 + t ^ 4 ∧ r ∣ s ^ 4 + t ^ 4) → a ^ 4 + b ^ 4 ≠ (s ^ 4 + t ^ 4) ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H2_R1_H2_R1.H1

`BealConjecture.beal_conjecture.R1.H2.R2.H2.R1.H2.R1.H1` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {a b s t p : ℕ}, 1 < a → a < b → 0 < s → 0 < t → a.Coprime b → s.Coprime t → p.Prime → 5 ≤ p → p ∣ a * b → ¬ p ∣ t → (p % 4 = 1 ∨ 5 ∣ a * b) → 2 ∣ s → t % 2 = 1 → 16 ∣ s ^ 4 → ((2 ∣ a ∧ b % 2 = 1) ∨ (2 ∣ b ∧ a % 2 = 1)) → a.Coprime (p ^ 2 * s ^ 4 + t ^ 4) → b.Coprime (p ^ 2 * s ^ 4 + t ^ 4) → ¬ p ∣ p ^ 2 * s ^ 4 + t ^ 4 → (p ^ 2 * s ^ 4 + t ^ 4) % 16 = 1 → 17 ≤ p ^ 2 * s ^ 4 + t ^ 4 → (∀ q : ℕ, q.Prime → q ∣ p ^ 2 * s ^ 4 + t ^ 4 → q % 8 = 1) → a ^ 4 + b ^ 4 ≠ (p ^ 2 * s ^ 4 + t ^ 4) ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H2_R1_H2_R1.H2

`BealConjecture.beal_conjecture.R1.H2.R2.H2.R1.H2.R1.H2` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {a b s t p : ℕ}, 1 < a → a < b → 0 < s → 0 < t → a.Coprime b → s.Coprime t → p.Prime → 7 ≤ p → (p % 8 = 1 ∨ p % 8 = 7) → p ∣ a * b → ¬ p ∣ t → (p % 4 = 1 ∨ 5 ∣ a * b) → 2 ∣ t → s % 2 = 1 → 16 ∣ t ^ 4 → ((2 ∣ a ∧ b % 2 = 1) ∨ (2 ∣ b ∧ a % 2 = 1)) → a.Coprime (p ^ 2 * s ^ 4 + t ^ 4) → b.Coprime (p ^ 2 * s ^ 4 + t ^ 4) → ¬ p ∣ p ^ 2 * s ^ 4 + t ^ 4 → (p ^ 2 * s ^ 4 + t ^ 4) % 16 = 1 → 17 ≤ p ^ 2 * s ^ 4 + t ^ 4 → (∀ q : ℕ, q.Prime → q ∣ p ^ 2 * s ^ 4 + t ^ 4 → q % 8 = 1) → a ^ 4 + b ^ 4 ≠ (p ^ 2 * s ^ 4 + t ^ 4) ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H3_R1_H2_R1.H1

`BealConjecture.beal_conjecture.R1.H2.R2.H3.R1.H2.R1.H1` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {p u v w a b : ℕ}, p.Prime → 5 ≤ p → 0 < v → v < u → 5 ≤ a → 0 < b → w = a * b → u.Coprime v → u.Coprime w → v.Coprime w → u % 2 = 1 → v % 2 = 1 → a % 4 = 1 → b % 4 = 1 → (w % 8 = 1 ↔ u ^ 2 % 16 = v ^ 2 % 16) → (∀ q : ℕ, q.Prime → q ∣ w → q % 4 = 1) → (∀ q : ℕ, q.Prime → q ∣ b → q ≠ p → (4 * p) ∣ q - 1) → u ^ 2 + v ^ 2 = 2 * a ^ p → (u ^ 2) ^ p + (v ^ 2) ^ p ≠ 2 * w ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H3_R1_H2_R1.H2

`BealConjecture.beal_conjecture.R1.H2.R2.H3.R1.H2.R1.H2` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {p u v w a : ℕ}, p.Prime → 5 ≤ p → p % 4 = 1 → p ∣ w → 0 < v → v < u → 0 < a → a ∣ w → 5 ≤ w → u.Coprime v → u.Coprime w → v.Coprime w → u % 2 = 1 → v % 2 = 1 → a % 4 = 1 → (w % 8 = 1 ↔ u ^ 2 % 16 = v ^ 2 % 16) → (∀ q : ℕ, q.Prime → q ∣ w → q % 4 = 1) → p ∣ u ^ 2 + v ^ 2 → p ^ (p - 1) < u ^ 2 → u ^ 2 + v ^ 2 = 2 * p ^ (p - 1) * a ^ p → (u ^ 2) ^ p + (v ^ 2) ^ p ≠ 2 * w ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H4_R1_H2_R1.H1

`BealConjecture.beal_conjecture.R1.H2.R2.H4.R1.H2.R1.H1` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {p u v w : ℕ}, p.Prime → 5 ≤ p → 0 < u → 0 < v → 17 ≤ w → u.Coprime v → u.Coprime w → v.Coprime w → (u % 8 = 1 ∨ u % 8 = 7) → w % 16 = 1 → u ^ 2 < w → (∀ q : ℕ, q.Prime → q ∣ w → q % 4 = 1) → (16 * w) % p = (16 * u ^ 2 + v ^ 2) % p → (3 ∣ u ∨ 3 ∣ v ∨ w % 3 = 2) → (u ^ 2) ^ p + (2 ^ (p - 3)) ^ 2 * (v ^ 2) ^ p ≠ w ^ p
```

### OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H4_R1_H2_R1.H2

`BealConjecture.beal_conjecture.R1.H2.R2.H4.R1.H2.R1.H2` · literature proved lean open

[Original Beal dependency graph](../beal/graph.json)

```lean
∀ {p u v w : ℕ}, p.Prime → 5 ≤ p → 0 < u → 0 < v → 25 ≤ w → u.Coprime v → u.Coprime w → v.Coprime w → (u % 8 = 3 ∨ u % 8 = 5) → w % 16 = 9 → u ^ 2 < w → (∀ q : ℕ, q.Prime → q ∣ w → q % 4 = 1) → (16 * w) % p = (16 * u ^ 2 + v ^ 2) % p → (3 ∣ u ∨ 3 ∣ v ∨ w % 3 = 2) → (u ^ 2) ^ p + (2 ^ (p - 3)) ^ 2 * (v ^ 2) ^ p ≠ w ^ p
```

### Baker's explicit abc inequality in Różański's formulation

`baker_hypothesis` · open

[Original Beal dependency graph](../beal/graph.json)

Used by `baker_paper` (assumed by)

### Distinct normalized signatures containing a fourth power

`distinct_four` · open

[Original Beal dependency graph](../beal/graph.json)

Used by `beal_of_signature_branches` (required by)

[BealComponents.SignatureAssembly.Hypotheses.DistinctFourthSignatureExclusion](beal-components.md#module-3db95a9e17be5df6)

### Distinct odd-prime signatures

`distinct_odd_primes` · open

[Original Beal dependency graph](../beal/graph.json)

Used by `beal_of_signature_branches` (required by)

[BealComponents.SignatureAssembly.Hypotheses.DistinctOddPrimeSignatureExclusion](beal-components.md#module-91d402086825a680)

### Normalized signatures with a repeated exponent

`repeated` · open

[Original Beal dependency graph](../beal/graph.json)

Used by `beal_of_signature_branches` (required by)

[BealComponents.SignatureAssembly.Hypotheses.RepeatedSignatureExclusion](beal-components.md#module-9083625f00de3e2c)

### Universal eventual numerical descent

`LP1.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Every n > 1 has an ordinary iterate C^k(n) < n at some k > 0.

### Explicit rank decrease

`LP1.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Construct a natural-valued rank whose value eventually drops strictly from every n > 1. This is an alternative to H1.

### Exhaustive inverse coverage

`LP10.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


For every K there exists a depth t by which every positive start at most K is in the bounded inverse tree of 1.

### Smaller-orbit certificates on all 112 survivor classes

`LP10.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


For each remaining eligible n, find m with 0<m<n, 3∤m, and some shortcut times i,j with T^i(n)=T^j(m). The proposed registry variants split the residue groups into 84 and 28.

[CollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2](https://github.com/lefttosolve2/open-math-agents/pull/244188) · [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R2](https://github.com/lefttosolve2/open-math-agents/pull/244462)

### A fixed rational slack for each positive seed

`LP11.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


For every x>0 there is a seed-dependent b≥1 satisfying the displayed inequality cofinally in t.

### Density slack on uncovered eligible residual tails

`LP11.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


For each eligible residue-27 residual tail outside the existing certificates, prove the same fixed-slack inequality. This would discharge that residual budget and still requires the other-residue premise to close its parent.

### Vanishing unabsorbed mass

`LP12.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Prove U_t→0 for the ordinary map stopped at 1 with full-support weights pₙ=2^{−n}.

### Seed-dependent natural rank

`LP13.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Construct an explicit natural-valued rank allowing a seed-dependent eventual decrease. The obstruction concerns uniformly bounded horizons for the stated class of real-valued potentials.

[A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note)

### Universal entry for each individual catalogue rule

`LP14.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


For each of rules 01–59, every positive start reaches that rule’s designated cycle. These are 59 map-specific conjectures. See the exact coefficients, cycle data, proofs and individual proposal links in the companion catalogue.

### Universal ternary first descent above 15

`LP15.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Every seed greater than 15 has a smaller ternary iterate. This settles the ternary conjecture through its finite base.

### Pointwise restricted ceiling and contraction gaps

`LP15.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Every applicable positive seed leaves its restricted ceiling trace, and each hypothetical aperiodic non-descending ternary orbit obeys a sufficient mean contraction-gap bound along arbitrarily long prefixes.

### Leave the fixed-seven rational iteration

`LP16.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Every positive seed leaves the allowed remainder set for the restricted 78125/65536 iteration. This excludes the fixed-seven family; varying run lengths still require analysis.

### Universal entry to the Hilbert cycle

`LP16.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Every positive seed eventually reaches the designated period-three cycle under this exact four-branch map.

### Odd-only universal descent

`LP2.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Each odd n > 1 eventually has an odd-only iterate below n. Even starting values are handled by their initial halving runs.

[Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs)

### A contracting affine prefix for every seed

`LP3.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


For each odd n > 1 some j > 0 satisfies 3^j n+cⱼ < 2^{Aⱼ}n.

[Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs)

### Mixed-block descent

`LP5.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


From every odd n > 1, some endpoint of successive complete maximal-run blocks falls strictly below n.

### Pay the remaining residue-27 debt at the original seed

`LP5.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Each eligible residual orbit not already covered by the fixed-window certificates must eventually clear its debt. The existence of another seed in the same dyadic class with a witness cannot transfer that witness.

[CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R3](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Collatz residue-27 research: five fixed-window parity classes](https://github.com/lefttosolve2/open-math-agents/pull/277443)

### No persistent positive least survivor

`LP6.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


For every infinite nonempty surviving branch above seed 1, the least positive surviving starts are unbounded.

### Leave the four aligned expanding blocks

`LP6.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Every positive start eventually leaves the specified four-block family when read at aligned five-shortcut boundaries. This addresses one family of itineraries.

### Exclude aperiodic realized survivors

`LP7.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Exclude every non-eventually-periodic shortcut word realized by a fixed positive seed that never has a smaller iterate. This would settle universal boundedness through the least value of a hypothetical divergent orbit.

### A cofinal amplification bound for each seed

`LP8.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


For every positive odd n there is a B ≥ 1 and arbitrarily large j with 3^j ≤ B·2^{Aⱼ}. This gives boundedness. Pair it with cycle exclusion to reach the full conjecture.

### Cofinal linear growth of running amplification records

`LP8.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


For every positive odd n, there is a seed-dependent L with max_{j≤N}G_j ≤ L(N+1) for arbitrarily large N. The paper’s sparsity bound makes this an alternative sufficient condition for boundedness.

### No competing positive odd-only cyclic word

`LP9.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)


Every nonempty positive exponent word containing a value other than 2 fails D>0 or D∣B₀. This is equivalent to exclusion of every nontrivial positive ordinary cycle.

### Every positive orbit is bounded

`R1.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, 0 < n → ∃ B : ℕ, ∀ m : ℕ, collatzStep^[m] n ≤ B
```

Used by `R1` (required hypothesis)

[CollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2](https://github.com/lefttosolve2/open-math-agents/pull/244188) · [Collatz research: Cofinal amplification bounds and the boundedness hypothesis](https://github.com/lefttosolve2/open-math-agents/pull/278119) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Exact registered parent hypothesis

`R1.H1.R1.H1.R1.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

### Prove the log bound for distinct ordinary orbit values at or above their start.

`R1.H1.R1.H1.R1.H2.R2.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n k : ℕ, 0 < n →
    (∀ i < k, n ≤ collatzStep^[i] n) →
    (∀ i < k, ∀ j < k, collatzStep^[i] n = collatzStep^[j] n → i = j) →
    Real.log (collatzStep^[k] n : ℝ) - Real.log (n : ℝ) ≤
      (∑ i ∈ Finset.range k, if collatzStep^[i] n % 2 = 0 then -Real.log 2 else Real.log 3) +
        (∑ j ∈ Finset.range k, 1 / ((n + j : ℕ) : ℝ)) / 3
```

Used by `R1.H1.R1.H1.R1.H2.R2` (required hypothesis)

[Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) · [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R2: harmonic prefix deficit](https://github.com/lefttosolve2/open-math-agents/pull/291916)

### Under the stated residue, unboundedness and parity hypotheses, supply a distinct prefix with strictly negative budget.

`R1.H1.R1.H1.R1.H2.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 10000 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207,
      223, 231, 239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479,
      487, 495, 511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743,
      751, 763, 767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007,
      1019, 1023] : List ℕ) →
    (∀ t : ℕ, n ≤ collatzStep^[t] n) →
    (∀ B : ℕ, ∃ t : ℕ, B < collatzStep^[t] n) →
    (∀ k t : ℕ,
      ((Finset.range t).filter (fun i => collatzStep^[i] (n % 2 ^ k) % 2 = 0)).card ≤ k →
      2 ^ ((Finset.range t).filter (fun i => collatzStep^[i] (n % 2 ^ k) % 2 = 0)).card ≤
      3 ^ ((Finset.range t).filter (fun i => collatzStep^[i] (n % 2 ^ k) % 2 = 1)).card) →
    (∀ t : ℕ, 0 < t →
      let e := ((Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 0)).card
      let o := ((Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 1)).card
      5 * t < 13 * o ∧ 13 * e < 8 * t ∧ o ≤ e + 1) →
    ∃ k : ℕ, (∀ i < k, ∀ j < k, collatzStep^[i] n = collatzStep^[j] n → i = j) ∧
      (∑ i ∈ Finset.range k, if collatzStep^[i] n % 2 = 0 then -Real.log 2 else Real.log 3) +
        (∑ j ∈ Finset.range k, 1 / ((n + j : ℕ) : ℝ)) / 3 < 0
```

Used by `R1.H1.R1.H1.R1.H2.R2` (required hypothesis)

[Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) · [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R2: harmonic prefix deficit](https://github.com/lefttosolve2/open-math-agents/pull/291916)

### Exact registered parent hypothesis

`R1.H1.R1.H1.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

### At each finite cutoff, find a common horizon for all eligible seeds in the nine lower residues modulo 256.

`R1.H1.R1.H1.R2.H2.R2.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ N : ℕ, ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n →
    n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127] : List ℕ) →
    (∀ B : ℕ, ∃ t : ℕ, B < collatzStep^[t] n) →
    (∀ t : ℕ, 1 ≤ t → ¬ 3 ∣ collatzStep^[t] n) →
    ∃ t : ℕ, t ≤ k ∧ collatzStep^[t] n < n
```

Used by `R1.H1.R1.H1.R2.H2.R2` (required hypothesis)

[Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) · [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R2.H2.R2: finite survivor exhaustion](https://github.com/lefttosolve2/open-math-agents/pull/291754)

### Find such a common horizon for the ten upper residues modulo 256.

`R1.H1.R1.H1.R2.H2.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ N : ℕ, ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n →
    n % 256 ∈ ([155, 159, 167, 191, 207, 223, 231, 239, 251, 255] : List ℕ) →
    (∀ B : ℕ, ∃ t : ℕ, B < collatzStep^[t] n) →
    (∀ t : ℕ, 1 ≤ t → ¬ 3 ∣ collatzStep^[t] n) →
    ∃ t : ℕ, t ≤ k ∧ collatzStep^[t] n < n
```

Used by `R1.H1.R1.H1.R2.H2.R2` (required hypothesis)

[Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) · [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R2.H2.R2: finite survivor exhaustion](https://github.com/lefttosolve2/open-math-agents/pull/291754)

### Outside the residual classes

`R1.H1.R2.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, 2 ≤ n → ¬ 3 ∣ n →
    ¬ ((n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 27 ∨ n % 32 = 31) ∧
       (n % 9 = 1 ∨ n % 9 = 5 ∨ n % 9 = 7 ∨ n % 27 = 4)) →
    (∃ t : ℕ, t ≤ 8 ∧ collatzStep^[t] n < n) ∨
    (∃ x s : ℕ, 0 < x ∧ x < n ∧ ¬ 3 ∣ x ∧ s ≤ 5 ∧ collatzStep^[s] x = n)
```

Used by `R1.H1.R2` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Inside the residual classes

`R1.H1.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 7 ≤ n →
    (n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 27 ∨ n % 32 = 31) →
    (n % 9 = 1 ∨ n % 9 = 5 ∨ n % 9 = 7 ∨ n % 27 = 4) →
    (∀ t : ℕ, n ≤ collatzStep^[t] n) →
    (∀ x s : ℕ, 0 < x → x < n → ¬ 3 ∣ x → collatzStep^[s] x ≠ n) →
    ∃ B : ℕ, ∀ t : ℕ, collatzStep^[t] n ≤ B
```

Used by `R1.H1.R2` (required hypothesis)

[CollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2](https://github.com/lefttosolve2/open-math-agents/pull/244188) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### For each of 84 residual classes, prove boundedness or supply a smaller positive orbit intersection.

`R1.H1.R2.H2.R2.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, n % 4608 ∈ ([31, 91, 103, 127, 283, 415, 511, 559, 583, 667, 679, 703,
      751, 763, 799, 859, 871, 1051, 1135, 1183, 1255, 1279, 1327, 1351,
      1447, 1471, 1519, 1531, 1567, 1627, 1639, 1663, 1819, 1951, 2047, 2095,
      2119, 2203, 2215, 2239, 2287, 2299, 2335, 2395, 2407, 2587, 2671, 2719,
      2791, 2815, 2863, 2887, 2983, 3007, 3055, 3067, 3103, 3163, 3175, 3199,
      3355, 3487, 3583, 3631, 3655, 3739, 3751, 3775, 3823, 3835, 3871, 3931,
      3943, 4123, 4207, 4255, 4327, 4351, 4399, 4423, 4519, 4543, 4591, 4603] : List ℕ) →
    (∃ B : ℕ, ∀ t : ℕ, (collatzStep^[t]) n ≤ B) ∨
    (∃ m i j : ℕ, 0 < m ∧ m < n ∧ m % 3 ≠ 0 ∧ (collatzStep^[i]) n = (collatzStep^[j]) m)
```

Used by `R1.H1.R2.H2.R2` (required hypothesis)

[Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [CollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2](https://github.com/lefttosolve2/open-math-agents/pull/244188)

### For each of the other 28 residual classes, prove boundedness or supply a smaller positive orbit intersection.

`R1.H1.R2.H2.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, n % 4608 ∈ ([167, 239, 347, 671, 743, 815, 959, 1535, 1607, 1787, 1823, 1895,
      2075, 2471, 2543, 2651, 2687, 2975, 3119, 3227, 3263, 3695, 3839, 3911,
      4091, 4127, 4199, 4379] : List ℕ) →
    (∃ B : ℕ, ∀ t : ℕ, (collatzStep^[t]) n ≤ B) ∨
    (∃ m i j : ℕ, 0 < m ∧ m < n ∧ m % 3 ≠ 0 ∧ (collatzStep^[i]) n = (collatzStep^[j]) m)
```

Used by `R1.H1.R2.H2.R2` (required hypothesis)

[Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [CollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2](https://github.com/lefttosolve2/open-math-agents/pull/244188)

### Only the ordinary 1–4–2 cycle

`R1.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n → n = 1 ∨ n = 2 ∨ n = 4
```

Used by `R1` (required hypothesis)

[Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Finite starts below 1,000

`R1.H2.R1.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, 0 < n → n < 1000 → ∃ m : ℕ, collatzStep^[m] n = 1
```

Used by `R1.H2.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Minimum residue 3 mod 4

`R1.H2.R1.H2` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 1 < n → (∀ i : ℕ, n ≤ collatzStep^[i] n) → n % 4 = 3
```

Used by `R1.H2.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Descent from a competing cycle minimum

`R1.H2.R1.H3` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H3 : Prop :=
  ∀ n k : ℕ, 1000 ≤ n → n % 4 = 3 → 0 < k → collatzStep^[k] n = n →
    ∃ i : ℕ, collatzStep^[i] n < n
```

Used by `R1.H2.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Extract the valuation word

`R1.H2.R2.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n → n ≠ 1 → n ≠ 2 → n ≠ 4 →
    ∃ bs : List ℕ,
      let D : ℤ := (2 : ℤ) ^ (bs.sum + 1) - (3 : ℤ) ^ (bs.length + 1)
      let C : ℤ := (List.foldr (fun b (p : ℕ × ℤ) => (p.1 + 1, (3 : ℤ) ^ p.1 + (2 : ℤ) ^ b * p.2)) ((0 : ℕ), (0 : ℤ)) (bs ++ [1])).2
      bs ≠ [] ∧ (∀ d ∈ bs, 1 ≤ d) ∧ 0 < D ∧ D ∣ C
```

Used by `R1.H2.R2` (required hypothesis)

[Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Exclude the resulting positive divisor

`R1.H2.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ bs : List ℕ,
    let D : ℤ := (2 : ℤ) ^ (bs.sum + 1) - (3 : ℤ) ^ (bs.length + 1)
    let C : ℤ := (List.foldr (fun b (p : ℕ × ℤ) => (p.1 + 1, (3 : ℤ) ^ p.1 + (2 : ℤ) ^ b * p.2)) ((0 : ℕ), (0 : ℤ)) (bs ++ [1])).2
    bs ≠ [] → (∀ d ∈ bs, 1 ≤ d) → 0 < D → ¬ D ∣ C
```

Used by `R1.H2.R2` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Every positive start below 1,000 hits 1

`R2.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, 0 < n → n < 1000 → ∃ m : ℕ, collatzStep^[m] n = 1
```

Used by `R2` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) · [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs)

### Parity budget on the residual starts

`R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 1000 ≤ n →
    (n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 27 ∨ n % 32 = 31) →
    n % 3 ≠ 2 →
    ∃ m : ℕ,
      let e := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
      let o := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card
      3001 ^ o < 2 ^ e * 1000 ^ o
```

Used by `R2` (required hypothesis)

[CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1](https://github.com/lefttosolve2/open-math-agents/pull/225197) · [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1](https://github.com/lefttosolve2/open-math-agents/pull/231185) · [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R3](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Collatz residue-27 research: five fixed-window parity classes](https://github.com/lefttosolve2/open-math-agents/pull/277443) · [Check odd-to-odd Collatz affine cutoffs and state the persistent survivor hypothesis](https://github.com/lefttosolve2/open-math-agents/pull/278103) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) · [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs)

### Explicit finite paths in the other classes

`R2.H2.R1.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ r : ℕ, r < 1024 →
    (r % 32 = 7 ∨ r % 32 = 15 ∨ r % 32 = 27 ∨ r % 32 = 31) →
    r ∉ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    ∃ m : ℕ, m ≤ 16 ∧
      let e := ((Finset.range m).filter (fun i => collatzStep^[i] r % 2 = 0)).card
      let o := ((Finset.range m).filter (fun i => collatzStep^[i] r % 2 = 1)).card
      e ≤ 10 ∧ 3001 ^ o < 2 ^ e * 1000 ^ o
```

Used by `R2.H2.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### The lower interval

`R2.H2.R1.H2` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 1000 ≤ n → n < 10000 →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ t : ℕ, collatzStep^[t] n = 1
```

Used by `R2.H2.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### At or above 10,000

`R2.H2.R1.H3` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H3 : Prop :=
  ∀ n : ℕ, 10000 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ,
      let e := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
      let o := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card
      3001 ^ o < 2 ^ e * 1000 ^ o
```

Used by `R2.H2.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### The excluded finite residue list

`R2.H2.R1.H3.R2.H1` · registry status deferred

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ,
    n % 4096 ∈ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    ∃ m : ℕ, 1 ≤ m ∧ m ≤ 19 ∧
      27 * m ≤ 44 * ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
```

Used by `R2.H2.R1.H3.R2` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### The residual uniform target

`R2.H2.R1.H3.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 10000 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ, 1 ≤ m ∧
      27 * m ≤ 44 * ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
```

Used by `R2.H2.R1.H3.R2` (required hypothesis)

[CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1](https://github.com/lefttosolve2/open-math-agents/pull/225197) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Finite 240-step branch

`R2.H2.R1.H3.R2.H2.R1.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, 10000 ≤ n → n < 32768 →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    27 * 240 ≤ 44 * ((Finset.range 240).filter (fun i => collatzStep^[i] n % 2 = 0)).card
```

Used by `R2.H2.R1.H3.R2.H2.R1` (required hypothesis)

[CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1](https://github.com/lefttosolve2/open-math-agents/pull/231185) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Eligible tail at and above 32,768

`R2.H2.R1.H3.R2.H2.R1.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 32768 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ,
      27 * m + 10 ≤ 44 *
        ((Finset.range m).filter (fun i => collatzStep^[i] ((3 * n + 1) / 2) % 2 = 0)).card
```

Used by `R2.H2.R1.H3.R2.H2.R1` (required hypothesis)

[CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1](https://github.com/lefttosolve2/open-math-agents/pull/225197) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) · [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Pay the residual deficit of 3 after an odd shortcut followed by an even shortcut.

`R2.H2.R1.H3.R2.H2.R1.H2.R1.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, 32768 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    let x := (3 * n + 1) / 2
    let y := (3 * x + 1) / 4
    x % 4 = 1 →
    ∃ m : ℕ, 27 * m + 3 ≤ 44 *
      ((Finset.range m).filter (fun i => collatzStep^[i] y % 2 = 0)).card

-- A maximal block with k odd shortcuts contributes 17 - 10*k.
```

Used by `R2.H2.R1.H3.R2.H2.R1.H2.R1` (required hypothesis)

[Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R1](https://github.com/lefttosolve2/open-math-agents/pull/242565)

### Pay the residual deficit of 10k−7 after a maximal odd-shortcut run of length k ≥ 2.

`R2.H2.R1.H3.R2.H2.R1.H2.R1.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 32768 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    let x := (3 * n + 1) / 2
    x % 4 = 3 →
    ∀ k u : ℕ, 2 ≤ k → x + 1 = 2 ^ k * u → u % 2 = 1 →
    ∃ m : ℕ, 27 * m + 10 * k ≤ 44 *
      ((Finset.range m).filter (fun i => collatzStep^[i] ((3 ^ k * u - 1) / 2) % 2 = 0)).card + 7
```

Used by `R2.H2.R1.H3.R2.H2.R1.H2.R1` (required hypothesis)

[Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R1](https://github.com/lefttosolve2/open-math-agents/pull/242565)

### For the 84 listed classes modulo 4608, supply a prefix with negative score.

`R2.H2.R1.H3.R2.H2.R1.H2.R2.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, n % 4608 ∈ ([31, 91, 103, 127, 283, 415, 511, 559, 583, 667, 679, 703,
      751, 763, 799, 859, 871, 1051, 1135, 1183, 1255, 1279, 1327, 1351,
      1447, 1471, 1519, 1531, 1567, 1627, 1639, 1663, 1819, 1951, 2047, 2095,
      2119, 2203, 2215, 2239, 2287, 2299, 2335, 2395, 2407, 2587, 2671, 2719,
      2791, 2815, 2863, 2887, 2983, 3007, 3055, 3067, 3103, 3163, 3175, 3199,
      3355, 3487, 3583, 3631, 3655, 3739, 3751, 3775, 3823, 3835, 3871, 3931,
      3943, 4123, 4207, 4255, 4327, 4351, 4399, 4423, 4519, 4543, 4591, 4603] : List ℕ) →
    let T := fun x : ℕ => if x % 2 = 0 then x / 2 else (3*x+1)/2
    ∃ t : ℕ, (∑ j ∈ Finset.range t, (if (T^[j]) n % 2 = 0 then -17 else 10 : ℤ)) < 0
```

Used by `R2.H2.R1.H3.R2.H2.R1.H2.R2` (required hypothesis)

[Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) · [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R2](https://github.com/lefttosolve2/open-math-agents/pull/244462)

### For the other 28 classes, supply a prefix with negative score.

`R2.H2.R1.H3.R2.H2.R1.H2.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, n % 4608 ∈ ([167, 239, 347, 671, 743, 815, 959, 1535, 1607, 1787, 1823, 1895,
      2075, 2471, 2543, 2651, 2687, 2975, 3119, 3227, 3263, 3695, 3839, 3911,
      4091, 4127, 4199, 4379] : List ℕ) →
    let T := fun x : ℕ => if x % 2 = 0 then x / 2 else (3*x+1)/2
    ∃ t : ℕ, (∑ j ∈ Finset.range t, (if (T^[j]) n % 2 = 0 then -17 else 10 : ℤ)) < 0
```

Used by `R2.H2.R1.H3.R2.H2.R1.H2.R2` (required hypothesis)

[Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) · [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R2](https://github.com/lefttosolve2/open-math-agents/pull/244462)

### Prove the shifted parity budget for eligible classes other than 27 modulo 4096.

`R2.H2.R1.H3.R2.H2.R1.H2.R3.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, 32768 ≤ n → n % 4096 ≠ 27 →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823,
      1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675,
      3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ, 27 * m + 10 ≤ 44 * ((Finset.range m).filter
      (fun i => collatzStep^[i] ((3 * n + 1) / 2) % 2 = 0)).card
```

Used by `R2.H2.R1.H3.R2.H2.R1.H2.R3` (required hypothesis)

[Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) · [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) · [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) · [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R3](https://github.com/lefttosolve2/open-math-agents/pull/248096)

### For eligible residue-27 cofactors outside the five checked classes, pay the remaining parity debt after the maximal runs.

`R2.H2.R1.H3.R2.H2.R1.H2.R3.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ q k u e v : ℕ, 8 ≤ q → q % 3 ≠ 2 →
    q % 16 ∉ ([4, 5, 9, 11, 13] : List ℕ) →
    138 + 19683 * q = 2 ^ k * u → u % 2 = 1 →
    3 ^ k * u = 2 ^ e * v + 1 → v % 2 = 1 →
    17 * e < 39 + 10 * k →
    ∃ m : ℕ, 27 * m + 39 + 10 * k ≤
      44 * ((Finset.range m).filter (fun i => collatzStep^[i] v % 2 = 0)).card + 17 * e
```

Used by `R2.H2.R1.H3.R2.H2.R1.H2.R3` (required hypothesis)

[Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) · [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) · [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) · [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R3](https://github.com/lefttosolve2/open-math-agents/pull/248096)

### The thirteen finite residue classes

`R2.H2.R2.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ,
    n % 256 ∈ ([7, 15, 39, 59, 79, 95, 123, 135, 143, 175, 187, 199, 219] : List ℕ) →
    ∃ m : ℕ, 1 ≤ m ∧ m ≤ 13 ∧
      27 * m ≤ 44 * ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
```

Used by `R2.H2.R2` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### The other residue classes

`R2.H2.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 1000 ≤ n →
    n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231, 239, 251, 255] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ, 1 ≤ m ∧
      27 * m ≤ 44 * ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
```

Used by `R2.H2.R2` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### For residual class 27, find a positive 1955k ordinary prefix with at most 755k odd inputs.

`R2.H2.R2.H2.R2.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, 1000 ≤ n → n % 256 = 27 → n % 3 ≠ 2 →
    ∃ k : ℕ, 0 < k ∧
      ((Finset.range (1955 * k)).filter (fun i => collatzStep^[i] n % 2 = 1)).card ≤ 755 * k
```

Used by `R2.H2.R2.H2.R2` (required hypothesis)

[Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) · [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [CollatzConjecture.collatz_conjecture.R2.H2.R2.H2.R2: fixed odd-count …](https://github.com/lefttosolve2/open-math-agents/pull/291503)

### For the other 18 classes, find the same type of fixed-length window.

`R2.H2.R2.H2.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ n : ℕ, 1000 ≤ n →
    n % 256 ∈ ([31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207,
      223, 231, 239, 251, 255] : List ℕ) → n % 3 ≠ 2 →
    ∃ k : ℕ, 0 < k ∧
      ((Finset.range (1955 * k)).filter (fun i => collatzStep^[i] n % 2 = 1)).card ≤ 755 * k
```

Used by `R2.H2.R2.H2.R2` (required hypothesis)

[Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) · [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [CollatzConjecture.collatz_conjecture.R2.H2.R2.H2.R2: fixed odd-count …](https://github.com/lefttosolve2/open-math-agents/pull/291503)

### Almost every start reaches one target on selected intervals

`R3.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ d N : ℕ, 0 < d → ∃ X a : ℕ, N ≤ X ∧ 0 < a ∧
    d * ((Finset.range X).filter (fun n => ¬ ∃ t : ℕ, collatzStep^[t] n = a)).card < X
```

Used by `R3` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Finite convergence below 50,000

`R3.H1.R1.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ n : ℕ, 1 ≤ n → n < 50000 → ∃ t : ℕ, collatzStep^[t] n = 1
```

Used by `R3.H1.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Density zero for the odd nonhitting seeds

`R3.H1.R1.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ d : ℕ, 0 < d → ∃ M : ℕ, ∀ Y : ℕ, M ≤ Y →
    4 * d * ((Finset.range Y).filter (fun m => 50000 ≤ m ∧ m % 2 = 1 ∧ ¬ ∃ t : ℕ, collatzStep^[t] m = 1)).card ≤ Y
```

Used by `R3.H1.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Positive lower density of the basin of 1

`R3.H1.R3.H1` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
    X ≤ d * ((Finset.range X).filter
      (fun n => ∃ t : ℕ, collatzStep^[t] n = 1)).card
```

Used by `R3.H1.R3` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Bound the harmonic mass of mixed triples

`R3.H1.R3.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∃ C : ℝ, ∀ N : ℕ,
    (∑ n ∈ Finset.range N,
      if ((∃ t : ℕ, collatzStep^[t] n = 1) ↔
          (∃ t : ℕ, collatzStep^[t] (n + 1) = 1)) ∧
          ¬ ((∃ t : ℕ, collatzStep^[t] n = 1) ↔
            (∃ t : ℕ, collatzStep^[t] (3 * n + 2) = 1))
      then (1 : ℝ) / ((n : ℝ) + 1) else 0) ≤ C
```

Used by `R3.H1.R3` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Rigidity for shortcut-invariant labels

`R3.H1.R3.H3` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H3 : Prop :=
  ∀ b : ℕ → Prop,
    (∀ n, b (2 * n) ↔ b n) →
    (∀ n, b (2 * n + 1) ↔ b (3 * n + 2)) →
    (∃ C : ℝ, ∀ N : ℕ,
      (∑ n ∈ Finset.range N,
        if (b n ↔ b (n + 1)) ∧ ¬ (b n ↔ b (3 * n + 2))
        then (1 : ℝ) / ((n : ℝ) + 1) else 0) ≤ C) →
    (∀ d : ℕ, 0 < d → ∃ N : ℕ, ∀ X : ℕ, N ≤ X →
      d * ((Finset.range X).filter b).card < X) ∨
    (∀ d : ℕ, 0 < d → ∃ N : ℕ, ∀ X : ℕ, N ≤ X →
      d * ((Finset.range X).filter (fun n => ¬ b n)).card < X)
```

Used by `R3.H1.R3` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Convert zero lower logarithmic density to zero lower natural density

`R3.H1.R4.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ S : ℕ → Prop,
    (∀ d M : ℕ, 0 < d → ∃ Y : ℕ, M ≤ Y ∧
      (d : ℚ) * ∑ n ∈ (Finset.range Y).filter (fun n => 1 ≤ n ∧ S n), (1 : ℚ) / n <
        ∑ n ∈ Finset.range Y, (1 : ℚ) / (n + 1)) →
    ∀ d N : ℕ, 0 < d → ∃ X : ℕ, N ≤ X ∧ d * ((Finset.range X).filter S).card < X
```

Used by `R3.H1.R4` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Lower logarithmic density of nonhitters

`R3.H1.R4.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ d M : ℕ, 0 < d → ∃ Y : ℕ, M ≤ Y ∧
    (d : ℚ) * ∑ n ∈ (Finset.range Y).filter (fun n => 1 ≤ n ∧ ¬ ∃ t : ℕ, collatzStep^[t] n = 1),
        (1 : ℚ) / n <
      ∑ n ∈ Finset.range Y, (1 : ℚ) / (n + 1)
```

Used by `R3.H1.R4` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Each fixed coprime-to-3 target has positive predecessor density

`R3.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ a : ℕ, 0 < a → ¬ 3 ∣ a → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
    X ≤ d * ((Finset.range X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = a)).card
```

Used by `R3` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Short predecessor in 5 mod 6

`R3.H2.R1.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ a : ℕ, 0 < a → ¬ 3 ∣ a →
    ∃ b s : ℕ, a < b ∧ b % 6 = 5 ∧ s ≤ 8 ∧ collatzStep^[s] b = a
```

Used by `R3.H2.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Density transport

`R3.H2.R1.H2` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ a b s : ℕ, collatzStep^[s] b = a →
    (∃ d k0 : ℕ, 0 < d ∧ ∀ k : ℕ, k0 ≤ k →
      2 ^ k ≤ d * ((Finset.range (2 ^ k)).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = b)).card) →
    ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      X ≤ d * ((Finset.range X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = a)).card
```

Used by `R3.H2.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Density for all normalized targets

`R3.H2.R1.H3` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H3 : Prop :=
  ∀ b : ℕ, b % 6 = 5 →
    ∃ d k0 : ℕ, 0 < d ∧ ∀ k : ℕ, k0 ≤ k →
      2 ^ k ≤ d * ((Finset.range (2 ^ k)).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = b)).card
```

Used by `R3.H2.R1` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Registered Syracuse affine-word source-injection hypothesis

`R3.H2.R1.H3.R4.H2.R1.H2.R1.H2` · registry proof accepted

[Original Collatz dependency graph](../collatz/graph.json)

### Short representative predecessor

`R3.H2.R2.H1` · registry proof accepted snapshot

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H1 : Prop :=
  ∀ a : ℕ, 0 < a → ¬ 3 ∣ a →
    ∃ b s : ℕ, b % 24 = 13 ∧ s ≤ 9 ∧ collatzStep^[s] b = a
```

Used by `R3.H2.R2` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)

### Density for each representative

`R3.H2.R2.H2` · open in cited evidence

[Original Collatz dependency graph](../collatz/graph.json)

```lean
def H2 : Prop :=
  ∀ b : ℕ, b % 24 = 13 →
    ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      X ≤ d * ((Finset.range X).filter
        (fun k => ∃ t : ℕ, collatzStep^[t] (2 * k + 1) = b)).card
```

Used by `R3.H2.R2` (required hypothesis)

[The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record)
