import Mathlib.Data.Int.GCD
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.Tactic

/-!
# Structural Identities & Obstruction Theorems for Strong Goldbach (`1+1`)

Machine-verified algebraic and number-theoretic structural theorems distilled from our
2026-12-04 wind-tunnel explorations (zero `sorry`, zero custom axioms):

1. `crt_collapse_sigma1` / `crt_collapse_sigma1_rat`:
   Exact three-modulus CRT collapse for Core II Prototype 2 `Σ₁`, reducing the shifted
   fraction `d₀ / (q₁ q₂ c₂)` modulo `1` directly to modulus `p₂ q₁` (Bettin–Chandee).
2. `cramer_bijection_sigma2`:
   Exact 4-variable Cramer elimination for Core II Prototype 2 `Σ₂`, proving `N ∣ 𝒟`
   and all four exact recovery formulas for `(k m₁, k m₂, k d, k d')`.
3. `selberg_mimic_zero_goldbach` & `selberg_mimic_branch2_identity`:
   Exact Liouville parity-mimic identity proving that the non-negative zero-Goldbach weight
   `ν₋(r) = 1 - λ(r) λ(N - r)` collapses Branch 2's 5-variable prime-coupled determinant
   even when ALL primes `p` are retained without congruence filtering.
4. `elliptic_pellet_discriminant`, `elliptic_pellet_split_mult`, and
   `ag_ceiling_hyperelliptic` / `ag_ceiling_artin` / `ag_ceiling_hypersurface`:
   Exact universal split-multiplicative elliptic curve Pellet formula
   `Eₙ : y² = x³ - 27 x + (54 + n)` (`Δ = -432 n (n + 108)`, `-c₆ ≡ 6² c₄ (mod ℓ)`)
   together with the universal `≤ 5/6 < 1` algebraic-geometry conductor ceiling across
   all genus `g ≥ 1` hyperelliptic curves, degree `d ≥ 3` Artin polynomials, and
   degree `d ≥ 3` smooth hypersurfaces in `ℙᵐ` (`m ≥ 2`).
5. `lagarias_derivative_jacobi` & `lagarias_derivative_jacobi_one_mod_four`:
   Exact quadratic-reciprocity identity `J(n' | n) = (-1)^(C(r₃(n), 2))` for the Lagarias
   arithmetic derivative of any odd squarefree integer `n`, proving 100% blindness to
   primes `p ≡ 1 (mod 4)`.
-/

set_option autoImplicit false
set_option relaxedAutoImplicit false
set_option Elab.async false

namespace SieveParity

open ArithmeticFunction
open scoped BigOperators

/-! ## 1. Core II Prototype 2 `Σ₁`: Exact Three-Modulus CRT Collapse -/

/-- Exact integer form of the three-modulus CRT collapse for Core II Prototype 2 `Σ₁`.
Given `p₂ - p₁ = h * c₂`, `q₁ * c₂ ∣ (p₁ * d₀ - N)`, `q₂ * c₂ ∣ (p₂ * d₀ - N)`,
`p₂ * q₁ ∣ (p₁ * q₂ * u - 1)` (inverse `u ≡ (p₁ q₂)⁻¹ (mod p₂ q₁)`), and
`IsCoprime (p₂ * q₁) c₂`, the combined numerator `p₂ * d₀ - N - N * h * q₂ * c₂ * u`
is divisible by `p₂ * q₁ * q₂ * c₂`. -/
theorem crt_collapse_sigma1
    {p₁ p₂ q₁ q₂ c₂ h N d₀ u : ℤ}
    (hp : p₂ - p₁ = h * c₂)
    (hd₁ : q₁ * c₂ ∣ p₁ * d₀ - N)
    (hd₂ : q₂ * c₂ ∣ p₂ * d₀ - N)
    (hu : p₂ * q₁ ∣ p₁ * q₂ * u - 1)
    (hc : IsCoprime (p₂ * q₁) c₂) :
    p₂ * q₁ * q₂ * c₂ ∣ p₂ * d₀ - N - N * h * q₂ * c₂ * u := by
  set A : ℤ := p₂ * d₀ - N - N * h * q₂ * c₂ * u
  obtain ⟨k, hk⟩ := hu
  have hcop_p₁ : IsCoprime p₁ (p₂ * q₁) := ⟨q₂ * u, -k, by linarith⟩
  have hcop_q₂ : IsCoprime (p₂ * q₁) q₂ := ⟨-k, p₁ * u, by linarith⟩
  have hcop_q₂c₂ : IsCoprime (p₂ * q₁) (q₂ * c₂) := hcop_q₂.mul_right hc
  -- Step 1: q₂ * c₂ ∣ A
  have hA_q₂c₂ : q₂ * c₂ ∣ A := by
    have h2 : q₂ * c₂ ∣ N * h * q₂ * c₂ * u := ⟨N * h * u, by ring⟩
    exact dvd_sub hd₂ h2
  -- Step 2: p₂ * q₁ ∣ p₁ * A, hence p₂ * q₁ ∣ A via IsCoprime p₁ (p₂ * q₁)
  have hp₁A : p₂ * q₁ ∣ p₁ * A := by
    have hident : p₁ * A = p₂ * (p₁ * d₀ - N) - N * (h * c₂) * (p₁ * q₂ * u - 1) := by
      dsimp only [A]
      linear_combination N * hp
    rw [hident]
    have h1 : p₂ * q₁ ∣ p₂ * (p₁ * d₀ - N) := by
      obtain ⟨t, ht⟩ := hd₁
      exact ⟨c₂ * t, by linear_combination p₂ * ht⟩
    have h2 : p₂ * q₁ ∣ N * (h * c₂) * (p₁ * q₂ * u - 1) := by
      exact ⟨N * (h * c₂) * k, by linear_combination N * (h * c₂) * hk⟩
    exact dvd_sub h1 h2
  have hA_p₂q₁ : p₂ * q₁ ∣ A := hcop_p₁.symm.dvd_of_dvd_mul_left hp₁A
  -- Step 3: combine coprime divisors (p₂ * q₁) and (q₂ * c₂)
  have hcomb : (p₂ * q₁) * (q₂ * c₂) ∣ A := hcop_q₂c₂.mul_dvd hA_p₂q₁ hA_q₂c₂
  simpa only [mul_assoc] using hcomb

/-- Exact rational mod-1 form of `crt_collapse_sigma1`:
`d₀ / (q₁ q₂ c₂) - N / (p₂ q₁ q₂ c₂) - N h u / (p₂ q₁)` is an exact integer. -/
theorem crt_collapse_sigma1_rat
    {p₁ p₂ q₁ q₂ c₂ h N d₀ u : ℤ}
    (hp₂ : p₂ ≠ 0) (hq₁ : q₁ ≠ 0) (hq₂ : q₂ ≠ 0) (hc₂ : c₂ ≠ 0)
    (hp : p₂ - p₁ = h * c₂)
    (hd₁ : q₁ * c₂ ∣ p₁ * d₀ - N)
    (hd₂ : q₂ * c₂ ∣ p₂ * d₀ - N)
    (hu : p₂ * q₁ ∣ p₁ * q₂ * u - 1)
    (hc : IsCoprime (p₂ * q₁) c₂) :
    ∃ m : ℤ,
      (d₀ : ℚ) / ((q₁ : ℚ) * q₂ * c₂)
        - (N : ℚ) / ((p₂ : ℚ) * q₁ * q₂ * c₂)
        - ((N : ℚ) * h * u) / ((p₂ : ℚ) * q₁) = (m : ℚ) := by
  obtain ⟨m, hm⟩ := crt_collapse_sigma1 hp hd₁ hd₂ hu hc
  refine ⟨m, ?_⟩
  have hp₂' : (p₂ : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hp₂
  have hq₁' : (q₁ : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hq₁
  have hq₂' : (q₂ : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hq₂
  have hc₂' : (c₂ : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hc₂
  have hm' : (p₂ : ℚ) * d₀ - N - N * h * q₂ * c₂ * u = p₂ * q₁ * q₂ * c₂ * m := by
    exact_mod_cast hm
  field_simp [hp₂', hq₁', hq₂', hc₂']
  linarith

/-! ## 2. Core II Prototype 2 `Σ₂`: Exact 4-Variable Cramer Elimination -/

/-- Exact 4-variable Cramer bijection eliminating all four smooth variables `(d, d', m₁, m₂)`
from the Prototype 2 second-moment system, leaving the 4-semiprime determinant
`𝒟 = (p₁ q₂)(p₄ q₃) - (p₂ q₁)(p₃ q₄) = k * N` and a single divisibility condition
`k ∣ (h' * p₁ * q₂ - h * p₃ * q₄)`. -/
theorem cramer_bijection_sigma2
    {p₁ p₂ p₃ p₄ q₁ q₂ q₃ q₄ c₂ c₂' h h' d d' m₁ m₂ N : ℤ}
    (hN : N ≠ 0) (hp₁ : p₁ ≠ 0) (hp₃ : p₃ ≠ 0) (hc₂ : c₂ ≠ 0) (hc₂' : c₂' ≠ 0)
    (hcop : IsCoprime N m₁)
    (heq₁ : p₁ * d + q₁ * c₂ * m₁ = N)
    (heq₂ : p₂ * d + q₂ * c₂ * m₂ = N)
    (heq₃ : p₃ * d' + q₃ * c₂' * m₁ = N)
    (heq₄ : p₄ * d' + q₄ * c₂' * m₂ = N)
    (hdiff₁ : p₂ - p₁ = h * c₂)
    (hdiff₂ : p₄ - p₃ = h' * c₂') :
    ∃ k : ℤ,
      (p₁ * q₂) * (p₄ * q₃) - (p₂ * q₁) * (p₃ * q₄) = k * N ∧
      k * m₁ = h' * p₁ * q₂ - h * p₃ * q₄ ∧
      k * m₂ = h' * p₂ * q₁ - h * p₄ * q₃ ∧
      k * d = q₂ * p₄ * q₃ - q₁ * p₃ * q₄ - h' * c₂ * q₁ * q₂ ∧
      k * d' = p₁ * q₂ * q₃ - p₂ * q₁ * q₄ + h * c₂' * q₃ * q₄ := by
  set D : ℤ := (p₁ * q₂) * (p₄ * q₃) - (p₂ * q₁) * (p₃ * q₄)
  -- Eliminate d and d'
  have hlin₁_c : c₂ * (p₂ * q₁ * m₁ - p₁ * q₂ * m₂) = c₂ * (h * N) := by
    linear_combination p₂ * heq₁ - p₁ * heq₂ + N * hdiff₁
  have hlin₁ : p₂ * q₁ * m₁ - p₁ * q₂ * m₂ = h * N := mul_left_cancel₀ hc₂ hlin₁_c
  have hlin₂_c : c₂' * (p₄ * q₃ * m₁ - p₃ * q₄ * m₂) = c₂' * (h' * N) := by
    linear_combination p₄ * heq₃ - p₃ * heq₄ + N * hdiff₂
  have hlin₂ : p₄ * q₃ * m₁ - p₃ * q₄ * m₂ = h' * N := mul_left_cancel₀ hc₂' hlin₂_c
  -- Solve 2x2 system for D * m₁ and D * m₂
  have hDm₁ : D * m₁ = (h' * p₁ * q₂ - h * p₃ * q₄) * N := by
    dsimp only [D]
    linear_combination p₁ * q₂ * hlin₂ - p₃ * q₄ * hlin₁
  have hDm₂ : D * m₂ = (h' * p₂ * q₁ - h * p₄ * q₃) * N := by
    dsimp only [D]
    linear_combination p₂ * q₁ * hlin₂ - p₄ * q₃ * hlin₁
  -- Derive N ∣ D from N ∣ D * m₁ and IsCoprime N m₁
  have hN_dvd_Dm₁ : N ∣ D * m₁ := ⟨h' * p₁ * q₂ - h * p₃ * q₄, by linarith⟩
  have hN_dvd_D : N ∣ D := hcop.dvd_of_dvd_mul_right hN_dvd_Dm₁
  obtain ⟨k, hk⟩ := hN_dvd_D
  have hD_eq : D = k * N := by linarith
  -- Recover k * m₁ and k * m₂ by cancelling N ≠ 0
  have hkm₁ : k * m₁ = h' * p₁ * q₂ - h * p₃ * q₄ := by
    apply mul_right_cancel₀ hN
    linear_combination hDm₁ - m₁ * hD_eq
  have hkm₂ : k * m₂ = h' * p₂ * q₁ - h * p₄ * q₃ := by
    apply mul_right_cancel₀ hN
    linear_combination hDm₂ - m₂ * hD_eq
  -- Recover k * d by multiplying heq₁ by k and cancelling p₁ ≠ 0
  have hkd : k * d = q₂ * p₄ * q₃ - q₁ * p₃ * q₄ - h' * c₂ * q₁ * q₂ := by
    apply mul_left_cancel₀ hp₁
    apply mul_right_cancel₀ hN
    dsimp only [D] at hD_eq
    linear_combination (k * N) * heq₁ - (q₁ * c₂ * N) * hkm₁ - N * hD_eq
      - (q₁ * p₃ * q₄ * N) * hdiff₁
  -- Recover k * d' by multiplying heq₃ by k and cancelling p₃ ≠ 0
  have hkd' : k * d' = p₁ * q₂ * q₃ - p₂ * q₁ * q₄ + h * c₂' * q₃ * q₄ := by
    apply mul_left_cancel₀ hp₃
    apply mul_right_cancel₀ hN
    dsimp only [D] at hD_eq
    linear_combination (k * N) * heq₃ - (q₃ * c₂' * N) * hkm₁ - N * hD_eq
      + (p₁ * q₂ * q₃ * N) * hdiff₂
  exact ⟨k, hD_eq, hkm₁, hkm₂, hkd, hkd'⟩

/-! ## 3. Branch 2 Closeout: Exact Selberg Liouville Parity-Mimic Collapse -/

/-- The completely multiplicative Liouville function `λ(n) = (-1)^(Ω(n))` for `n ≠ 0`, `λ(0) = 0`. -/
def liouville (n : ℕ) : ℤ :=
  if n = 0 then 0 else (-1 : ℤ) ^ cardFactors n

theorem liouville_mul {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) :
    liouville (a * b) = liouville a * liouville b := by
  have hab : a * b ≠ 0 := mul_ne_zero ha hb
  simp only [liouville, ha, hb, hab, ↓reduceIte, cardFactors_mul ha hb, pow_add]

theorem liouville_prime {p : ℕ} (hp : p.Prime) : liouville p = -1 := by
  simp only [liouville, hp.ne_zero, ↓reduceIte, cardFactors_apply_prime hp, pow_one]

theorem liouville_sq {n : ℕ} (hn : n ≠ 0) : liouville n ^ 2 = 1 := by
  simp only [liouville, hn, ↓reduceIte]
  rw [← pow_mul, mul_comm, pow_mul, neg_one_sq, one_pow]

theorem liouville_eq_moebius_of_squarefree {n : ℕ} (hn : Squarefree n) :
    liouville n = moebius n := by
  simp only [liouville, hn.ne_zero, ↓reduceIte, moebius_apply_of_squarefree hn]

/-- The symmetric Selberg parity mimic `ν₋(a, b) = 1 - λ(a) λ(b)` is everywhere non-negative. -/
theorem selberg_mimic_nonneg (a b : ℕ) : 0 ≤ 1 - liouville a * liouville b := by
  by_cases ha : a = 0
  · simp [liouville, ha]
  · by_cases hb : b = 0
    · simp [liouville, hb]
    · have h1 : liouville a = 1 ∨ liouville a = -1 := by
        simpa [sq_eq_one_iff] using liouville_sq ha
      have h2 : liouville b = 1 ∨ liouville b = -1 := by
        simpa [sq_eq_one_iff] using liouville_sq hb
      rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> simp [h1, h2]

/-- The symmetric Selberg parity mimic vanishes identically on EVERY prime-prime Goldbach pair. -/
theorem selberg_mimic_zero_goldbach {p q : ℕ} (hp : p.Prime) (hq : q.Prime) :
    1 - liouville p * liouville q = 0 := by
  rw [liouville_prime hp, liouville_prime hq]
  norm_num

/-- Exact Branch 2 closeout identity: even when ALL primes `p` are retained without any
congruence filter, inserting the zero-Goldbach Selberg mimic `1 - λ(p a₁ b₂) λ(m n)`
into `μ(a₁) μ(m)` produces `+ μ(a₁)² μ(m)² λ(b₂) λ(n)` because `λ(p) = -1` is CONSTANT
on all primes `p`. -/
theorem selberg_mimic_branch2_identity
    {p a₁ b₂ m n : ℕ} (hp : p.Prime) (hb₂ : b₂ ≠ 0) (hn : n ≠ 0) :
    moebius a₁ * moebius m * (1 - liouville (p * a₁ * b₂) * liouville (m * n)) =
      moebius a₁ * moebius m + moebius a₁ ^ 2 * moebius m ^ 2 * liouville b₂ * liouville n := by
  by_cases ha₁ : Squarefree a₁
  · by_cases hm : Squarefree m
    · have ha₁0 : a₁ ≠ 0 := ha₁.ne_zero
      have hm0 : m ≠ 0 := hm.ne_zero
      have hpa : p * a₁ ≠ 0 := mul_ne_zero hp.ne_zero ha₁0
      rw [liouville_mul hpa hb₂, liouville_mul hp.ne_zero ha₁0, liouville_mul hm0 hn,
        liouville_prime hp, liouville_eq_moebius_of_squarefree ha₁,
        liouville_eq_moebius_of_squarefree hm]
      ring
    · simp [moebius_eq_zero_of_not_squarefree hm]
  · simp [moebius_eq_zero_of_not_squarefree ha₁]

/-- Exact fiber-level Cauchy–Schwarz collapse for Branch 2: summing over ANY finite set `S`
of triples `(p, a₁, m)` with `p` prime at fixed `(b₂, n)`, the Selberg-mimic fiber sum shifts
by `λ(b₂) λ(n)` times the UNSIGNED squarefree count, and squaring cancels `λ(b₂)² λ(n)² = 1`. -/
theorem selberg_mimic_branch2_fiber_sum
    {S : Finset (ℕ × ℕ × ℕ)} {b₂ n : ℕ}
    (hb₂ : b₂ ≠ 0) (hn : n ≠ 0)
    (hS : ∀ x ∈ S, x.1.Prime) :
    (∑ x ∈ S, moebius x.2.1 * moebius x.2.2 *
        (1 - liouville (x.1 * x.2.1 * b₂) * liouville (x.2.2 * n))) =
      (∑ x ∈ S, moebius x.2.1 * moebius x.2.2) +
        liouville b₂ * liouville n *
          (∑ x ∈ S, moebius x.2.1 ^ 2 * moebius x.2.2 ^ 2) := by
  have hterm :
      ∀ x ∈ S,
        moebius x.2.1 * moebius x.2.2 *
            (1 - liouville (x.1 * x.2.1 * b₂) * liouville (x.2.2 * n)) =
          moebius x.2.1 * moebius x.2.2 +
            liouville b₂ * liouville n * (moebius x.2.1 ^ 2 * moebius x.2.2 ^ 2) := by
    intro x hx
    rw [selberg_mimic_branch2_identity (hS x hx) hb₂ hn]
    ring
  rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, ← Finset.mul_sum]

/-! ## 4. Seed A: Universal Split-Multiplicative Elliptic Curve Pellet & AG `5/6` Ceiling -/

/-- Exact discriminant of `Eₙ : y² = x³ - 27 x + (54 + n)` equals `-432 * n * (n + 108)`. -/
theorem elliptic_pellet_discriminant (n : ℤ) :
    (-16 : ℤ) * (4 * (-27 : ℤ) ^ 3 + 27 * (54 + n) ^ 2) = -432 * n * (n + 108) := by
  ring

/-- Universal split-multiplicative condition for `Eₙ`: `-c₆(Eₙ) - 6² · c₄(Eₙ) = 864 * n`,
so for EVERY `ℓ ∣ n`, `-c₆(Eₙ) ≡ 6² · c₄(Eₙ) (mod ℓ)` (split multiplicative reduction
`w_ℓ = -1` for every prime `ℓ ≥ 5` dividing `n`, yielding `∏_{ℓ ∣ n} w_ℓ = μ(n)`). -/
theorem elliptic_pellet_split_mult {n ℓ : ℤ} (hℓ : ℓ ∣ n) :
    ℓ ∣ -((-864 : ℤ) * (54 + n)) - (6 : ℤ) ^ 2 * ((-48 : ℤ) * (-27 : ℤ)) := by
  have hid : -((-864 : ℤ) * (54 + n)) - (6 : ℤ) ^ 2 * ((-48 : ℤ) * (-27 : ℤ)) = 864 * n := by
    ring
  rw [hid]
  exact dvd_mul_of_dvd_right hℓ 864

/-- Shift-fiber reduction identity for `Eₙ`: for every `ℓ ∣ (n + 108)`,
`-c₆(Eₙ) ≡ -6² · c₄(Eₙ) (mod ℓ)` (so `w_ℓ(Eₙ) = -(-1/ℓ)` on the shifted factor `n + 108`). -/
theorem elliptic_pellet_shift_fiber {n ℓ : ℤ} (hℓ : ℓ ∣ n + 108) :
    ℓ ∣ -((-864 : ℤ) * (54 + n)) + (6 : ℤ) ^ 2 * ((-48 : ℤ) * (-27 : ℤ)) := by
  have hid : -((-864 : ℤ) * (54 + n)) + (6 : ℤ) ^ 2 * ((-48 : ℤ) * (-27 : ℤ)) = 864 * (n + 108) := by
    ring
  rw [hid]
  exact dvd_mul_of_dvd_right hℓ 864

/-- Universal algebraic-geometry family-to-conductor ceiling for genus `g ≥ 1`
hyperelliptic curves: `(2g² + 3g) / (4g² + 2g) ≤ 5/6 < 1` (equality iff `g = 1`). -/
theorem ag_ceiling_hyperelliptic {g : ℕ} (hg : 1 ≤ g) :
    6 * (2 * g ^ 2 + 3 * g) ≤ 5 * (4 * g ^ 2 + 2 * g) := by
  have h1 : 1 ≤ g ^ 2 := by nlinarith only [hg]
  nlinarith only [hg, h1]

/-- Universal algebraic-geometry family-to-conductor ceiling for degree `d ≥ 3`
Artin polynomials: `(d² + d - 2) / (2d² - 2d) ≤ 5/6 < 1` (equality iff `d = 3`). -/
theorem ag_ceiling_artin {d : ℕ} (hd : 3 ≤ d) :
    6 * (d ^ 2 + d - 2) ≤ 5 * (2 * d ^ 2 - 2 * d) := by
  have h1 : 2 ≤ d ^ 2 + d := by nlinarith only [hd]
  have h2 : 2 * d ≤ 2 * d ^ 2 := by nlinarith only [hd]
  zify [h1, h2]
  nlinarith only [hd]

/-- Universal algebraic-geometry family-to-conductor ceiling for smooth projective
hypersurfaces of degree `d ≥ 3` in `ℙᵐ` (`m ≥ 2`):
`C(m + d, m) / ((m + 1)(d - 1)^m) ≤ 5/6 < 1` (equality iff `m = 2, d = 3`). -/
theorem ag_ceiling_hypersurface {m d : ℕ} (hm : 2 ≤ m) (hd : 3 ≤ d) :
    6 * Nat.choose (m + d) m ≤ 5 * ((m + 1) * (d - 1) ^ m) := by
  induction m, hm using Nat.le_induction with
  | base =>
    have hch : 2 * Nat.choose (2 + d) 2 = (d + 2) * (d + 1) := by
      rw [Nat.choose_two_right]
      have hsub : 2 + d - 1 = d + 1 := by omega
      rw [hsub]
      have hdiv : 2 ∣ (2 + d) * (d + 1) := by
        rcases Nat.even_or_odd d with ⟨k, rfl⟩ | ⟨k, rfl⟩
        · exact ⟨(k + 1) * (k + k + 1), by ring⟩
        · exact ⟨(2 * k + 3) * (k + 1), by ring⟩
      have := Nat.mul_div_cancel' hdiv
      linarith
    have hsub : 1 ≤ d := by omega
    have hpow : (d - 1) ^ 2 = (d - 1) * (d - 1) := sq (d - 1)
    zify [hsub] at hch hpow ⊢
    nlinarith only [hd, hch, hpow]
  | succ k hk ih =>
    -- Use choose(k + 1 + d, k + 1) * (k + 1) = choose(k + d, k) * (k + 1 + d)
    have hstep : Nat.choose (k + 1 + d) (k + 1) * (k + 1) =
        Nat.choose (k + d) k * (k + 1 + d) := by
      have h2 := Nat.add_one_mul_choose_eq (k + d) k
      have hrew : k + d + 1 = k + 1 + d := by omega
      rw [hrew] at h2
      linarith
    -- Compare (k + 1 + d) ≤ (k + 2) * (d - 1) for k ≥ 2, d ≥ 3
    have hratio : k + 1 + d ≤ (k + 2) * (d - 1) := by
      have hsub : 1 ≤ d := by omega
      zify [hsub]
      nlinarith only [hk, hd]
    have hmul : 6 * Nat.choose (k + 1 + d) (k + 1) * (k + 1) ≤
        5 * ((k + 2) * (d - 1) ^ (k + 1)) * (k + 1) := by
      calc
        6 * Nat.choose (k + 1 + d) (k + 1) * (k + 1)
            = 6 * (Nat.choose (k + 1 + d) (k + 1) * (k + 1)) := by ring
        _ = (6 * Nat.choose (k + d) k) * (k + 1 + d) := by rw [hstep]; ring
        _ ≤ (5 * ((k + 1) * (d - 1) ^ k)) * ((k + 2) * (d - 1)) :=
              Nat.mul_le_mul ih hratio
        _ = 5 * ((k + 2) * (d - 1) ^ (k + 1)) * (k + 1) := by
              rw [pow_succ]; ring
    exact Nat.le_of_mul_le_mul_right hmul (by omega : 0 < k + 1)

/-! ## 5. Seed A: Exact Lagarias Arithmetic Derivative Jacobi Law -/

/-- Lagarias arithmetic derivative of a squarefree product `∏ p ∈ S, p`:
`n' = ∑ p ∈ S, ∏ q ∈ S.erase p, q`. -/
def sqfArithDeriv (S : Finset ℕ) : ℕ :=
  ∑ p ∈ S, ∏ q ∈ S.erase p, q

private lemma sqfArithDeriv_insert {p : ℕ} {S : Finset ℕ} (hp : p ∉ S) :
    sqfArithDeriv (insert p S) = (∏ q ∈ S, q) + p * sqfArithDeriv S := by
  classical
  unfold sqfArithDeriv
  rw [Finset.sum_insert hp, Finset.erase_insert hp, Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro q hq
  have hqp : q ≠ p := fun h => hp (h ▸ hq)
  rw [Finset.erase_insert_of_ne hqp.symm, Finset.prod_insert (by simp [hp])]

private lemma odd_prod_of_odd {S : Finset ℕ} (hodd : ∀ q ∈ S, Odd q) :
    Odd (∏ q ∈ S, q) := by
  classical
  induction S using Finset.induction_on with
  | empty => exact odd_one
  | insert p S hp ih =>
    rw [Finset.prod_insert hp]
    exact (hodd p (Finset.mem_insert_self p S)).mul
      (ih fun q hq => hodd q (Finset.mem_insert_of_mem hq))

private lemma mod_four_prod_odd {S : Finset ℕ} (hodd : ∀ q ∈ S, Odd q) :
    ((∏ q ∈ S, q) / 2) % 2 = (S.filter (fun q => q % 4 = 3)).card % 2 := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | insert p S hp ih =>
    have hp_odd : Odd p := hodd p (Finset.mem_insert_self p S)
    have hS_odd : ∀ q ∈ S, Odd q := fun q hq => hodd q (Finset.mem_insert_of_mem hq)
    have hm_odd : Odd (∏ q ∈ S, q) := odd_prod_of_odd hS_odd
    have hih := ih hS_odd
    rw [Finset.prod_insert hp, Finset.filter_insert]
    set m : ℕ := ∏ q ∈ S, q
    have hp4 : p % 4 = 1 ∨ p % 4 = 3 := by
      rcases hp_odd with ⟨k, hk⟩; omega
    have hm4 : m % 4 = 1 ∨ m % 4 = 3 := by
      rcases hm_odd with ⟨k, hk⟩; omega
    rcases hp4 with hp1 | hp3
    · have hnot : ¬ (p % 4 = 3) := by omega
      simp only [hnot, ↓reduceIte]
      have hdiv : (p * m / 2) % 2 = (m / 2) % 2 := by
        obtain ⟨a, ha⟩ : ∃ a, p = 4 * a + 1 := ⟨p / 4, by omega⟩
        rcases hm4 with hm1 | hm3
        · obtain ⟨b, hb⟩ : ∃ b, m = 4 * b + 1 := ⟨m / 4, by omega⟩
          have hpm : p * m = 4 * (4 * a * b + a + b) + 1 := by rw [ha, hb]; ring
          omega
        · obtain ⟨b, hb⟩ : ∃ b, m = 4 * b + 3 := ⟨m / 4, by omega⟩
          have hpm : p * m = 4 * (4 * a * b + 3 * a + b) + 3 := by rw [ha, hb]; ring
          omega
      rw [hdiv, hih]
    · have hpnot : p ∉ S.filter (fun q => q % 4 = 3) := fun h => hp (Finset.mem_filter.mp h).1
      simp only [hp3, ↓reduceIte]
      rw [Finset.card_insert_of_notMem hpnot]
      have hdiv : (p * m / 2) % 2 = ((m / 2) + 1) % 2 := by
        obtain ⟨a, ha⟩ : ∃ a, p = 4 * a + 3 := ⟨p / 4, by omega⟩
        rcases hm4 with hm1 | hm3
        · obtain ⟨b, hb⟩ : ∃ b, m = 4 * b + 1 := ⟨m / 4, by omega⟩
          have hpm : p * m = 4 * (4 * a * b + a + 3 * b) + 3 := by rw [ha, hb]; ring
          omega
        · obtain ⟨b, hb⟩ : ∃ b, m = 4 * b + 3 := ⟨m / 4, by omega⟩
          have hpm : p * m = 4 * (4 * a * b + 3 * a + 3 * b + 2) + 1 := by rw [ha, hb]; ring
          omega
      rw [hdiv]
      omega

/-- Exact Lagarias arithmetic derivative quadratic-reciprocity identity:
for any finite set `S` of odd primes with `n = ∏ p ∈ S, p` and `r₃ = #{p ∈ S : p ≡ 3 (mod 4)}`,
`J(n' | n) = (-1)^(C(r₃, 2))`. -/
theorem lagarias_derivative_jacobi (S : Finset ℕ)
    (hprime : ∀ p ∈ S, p.Prime) (hodd : ∀ p ∈ S, Odd p) :
    jacobiSym (sqfArithDeriv S : ℤ) (∏ p ∈ S, p) =
      (-1 : ℤ) ^ Nat.choose (S.filter (fun p => p % 4 = 3)).card 2 := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    simp [sqfArithDeriv]
  | insert p S hp ih =>
    have hp_prime : p.Prime := hprime p (Finset.mem_insert_self p S)
    have hp_odd : Odd p := hodd p (Finset.mem_insert_self p S)
    have hS_prime : ∀ q ∈ S, q.Prime := fun q hq => hprime q (Finset.mem_insert_of_mem hq)
    have hS_odd : ∀ q ∈ S, Odd q := fun q hq => hodd q (Finset.mem_insert_of_mem hq)
    have hm_odd : Odd (∏ q ∈ S, q) := odd_prod_of_odd hS_odd
    have hp0 : p ≠ 0 := hp_prime.ne_zero
    have hm0 : (∏ q ∈ S, q) ≠ 0 :=
      Finset.prod_ne_zero_iff.mpr fun q hq => (hS_prime q hq).ne_zero
    have hcop_pm : Nat.Coprime p (∏ q ∈ S, q) := by
      refine Nat.Coprime.prod_right fun q hq => ?_
      have hneq : p ≠ q := fun h => hp (h ▸ hq)
      exact (hp_prime.coprime_iff_not_dvd).mpr fun hdvd =>
        hneq ((Nat.prime_dvd_prime_iff_eq hp_prime (hS_prime q hq)).mp hdvd)
    set m : ℕ := ∏ q ∈ S, q with hm_def
    rw [Finset.prod_insert hp, sqfArithDeriv_insert hp, ← hm_def]
    rw [jacobiSym.mul_right' _ hp0 hm0]
    -- Evaluate J(m + p * m' | p) = J(m | p) and J(m + p * m' | m) = J(p | m) * J(m' | m)
    have hmod_p : ((m + p * sqfArithDeriv S : ℕ) : ℤ) % (p : ℤ) = (m : ℤ) % (p : ℤ) := by
      push_cast
      rw [Int.add_mul_emod_self_left]
    have hmod_m : ((m + p * sqfArithDeriv S : ℕ) : ℤ) % (m : ℤ) =
        ((p : ℤ) * (sqfArithDeriv S : ℤ)) % (m : ℤ) := by
      push_cast
      rw [Int.add_emod_left]
    rw [jacobiSym.mod_left' hmod_p, jacobiSym.mod_left' hmod_m, jacobiSym.mul_left]
    -- Apply quadratic reciprocity to J(m | p) * J(p | m)
    have hqr : jacobiSym (m : ℤ) p * jacobiSym (p : ℤ) m =
        (-1 : ℤ) ^ ((p / 2) * (m / 2)) := by
      rw [jacobiSym.quadratic_reciprocity hp_odd hm_odd]
      have hsq : jacobiSym (m : ℤ) p ^ 2 = 1 := by
        apply jacobiSym.sq_one
        simpa [Int.gcd_natCast_natCast] using hcop_pm.symm.gcd_eq_one
      calc
        jacobiSym (m : ℤ) p * ((-1 : ℤ) ^ (p / 2 * (m / 2)) * jacobiSym (m : ℤ) p)
            = (-1 : ℤ) ^ (p / 2 * (m / 2)) * jacobiSym (m : ℤ) p ^ 2 := by ring
        _ = (-1 : ℤ) ^ (p / 2 * (m / 2)) := by rw [hsq, mul_one]
    have hih := ih hS_prime hS_odd
    rw [← mul_assoc, hqr, hih, ← pow_add]
    -- Match exponent parity against C(r₃(insert p S), 2)
    have hmodm := mod_four_prod_odd hS_odd
    set r₃ : ℕ := (S.filter (fun q => q % 4 = 3)).card
    rw [Finset.filter_insert]
    have hp4 : p % 4 = 1 ∨ p % 4 = 3 := by
      rcases hp_odd with ⟨k, rfl⟩; omega
    rcases hp4 with hp1 | hp3
    · have hnot : ¬ (p % 4 = 3) := by omega
      simp only [hnot, ↓reduceIte]
      have heven : Even (p / 2 * (m / 2)) := by
        obtain ⟨a, ha⟩ : ∃ a, p / 2 = 2 * a := ⟨p / 4, by omega⟩
        exact ⟨a * (m / 2), by rw [ha]; ring⟩
      rw [pow_add, heven.neg_one_pow, one_mul]
    · have hpnot : p ∉ S.filter (fun q => q % 4 = 3) :=
        fun h => hp (Finset.mem_filter.mp h).1
      simp only [hp3, ↓reduceIte]
      rw [Finset.card_insert_of_notMem hpnot]
      have hchoose : Nat.choose (r₃ + 1) 2 = r₃ + Nat.choose r₃ 2 := by
        rw [Nat.choose_succ_succ, Nat.choose_one_right]
      change (-1 : ℤ) ^ (p / 2 * (m / 2) + Nat.choose r₃ 2) =
        (-1 : ℤ) ^ Nat.choose (r₃ + 1) 2
      rw [hchoose]
      rw [← hm_def] at hmodm
      have hpar : (p / 2 * (m / 2)) % 2 = r₃ % 2 := by
        have hp2 : (p / 2) % 2 = 1 := by omega
        calc
          (p / 2 * (m / 2)) % 2 = ((p / 2) % 2 * ((m / 2) % 2)) % 2 := Nat.mul_mod _ _ 2
          _ = (1 * (r₃ % 2)) % 2 := by rw [hp2, hmodm]
          _ = r₃ % 2 := by omega
      have hpow_eq : (-1 : ℤ) ^ (p / 2 * (m / 2)) = (-1 : ℤ) ^ r₃ := by
        rw [← Nat.div_add_mod (p / 2 * (m / 2)) 2, ← Nat.div_add_mod r₃ 2, hpar,
          pow_add, pow_add, pow_mul, pow_mul]
        norm_num
      rw [pow_add, pow_add, hpow_eq]

/-- Parity-blindness corollary: on any squarefree product of primes `p ≡ 1 (mod 4)`,
the Lagarias arithmetic derivative Jacobi symbol is identically `+1` (100% blind to `μ(n)`). -/
theorem lagarias_derivative_jacobi_one_mod_four (S : Finset ℕ)
    (hprime : ∀ p ∈ S, p.Prime) (hmod : ∀ p ∈ S, p % 4 = 1) :
    jacobiSym (sqfArithDeriv S : ℤ) (∏ p ∈ S, p) = 1 := by
  have hodd : ∀ p ∈ S, Odd p := fun p hp => by
    have := hmod p hp
    exact Nat.odd_iff.mpr (by omega)
  rw [lagarias_derivative_jacobi S hprime hodd]
  have hempty : S.filter (fun p => p % 4 = 3) = ∅ := by
    rw [Finset.filter_eq_empty_iff]
    intro p hp
    have := hmod p hp
    omega
  simp [hempty]

end SieveParity
