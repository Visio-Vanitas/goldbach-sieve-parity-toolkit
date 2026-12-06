import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic
import SieveParity.AlgebraicIdentities

/-!
# Weighted-Sieve Duals (`4 P₁`, Sharp `6 P₁`) & Rough Goldbach–Chowla Absorption

Machine-verified cores of `V-2k-unconditional-rough-goldbach-chowla` and
`V-2k-optimal-u0-liouville-threshold-and-6P1-sharp-dual` (zero `sorry`, zero custom axioms):
1. `rough_indicator_ramare_absorption`, `roughIndicator_ramare_absorption`,
   `roughLiouville_ramare_absorption`, `roughLiouville_prime_absorption`:
   exact `z`-rough Ramaré absorption and Liouville-twisted multiplicativity.
2. `rough_u0_exact_liouville_bridge_le4`, `rough_u0_exact_liouville_bridge_le2`,
   `rough_u0_exact_liouville_bridge`: `2 P₁ + 2 P₃ = M - L`, `2 P₁ = M - L`, and `P₁ > 0`.
3. `prime_log_list_length_bounds`, `prime_log_list_cases`, `weighted_sieve_4P1_inequality`,
   `weighted_sieve_4P1_abstract`, `weighted_sieve_6P1_sharp_dual`, `weighted_sieve_6P1_zero_slack_cases`:
   concrete `List ℝ` (`∀ x ∈ t, 1/5 < x`, `t.sum = 1`) proof of every case `t.length ∈ {1,2,3,4}`
   lifted to `4 P₁ ≥ 3 M - 2 S₁ - L` and `6 P₁ ≥ 5 M - 4 S₁ + 2 S₂ - L` with zero-slack witnesses.
4. `selberg_even_adversary_obstruction`: even-supported non-negative weights have `P₁ = 0` and `L = M`.
-/

set_option autoImplicit false
set_option relaxedAutoImplicit false
set_option Elab.async false

namespace SieveParity.WeightedSieveDualsAndRoughChowla

open ArithmeticFunction
open scoped BigOperators

/-! ## 1. `z`-Rough Indicator & Liouville-Twisted Ramaré Absorption -/

/-- `n` is `z`-rough: `n ≠ 0` and every prime divisor of `n` strictly exceeds `z`. -/
def IsRough (z n : ℕ) : Prop := n ≠ 0 ∧ ∀ p : ℕ, p.Prime → p ∣ n → z < p

lemma isRough_iff_primeFactorsList (z n : ℕ) :
    IsRough z n ↔ n ≠ 0 ∧ ∀ p ∈ n.primeFactorsList, z < p :=
  ⟨fun ⟨hn, h⟩ => ⟨hn, fun p hp => let ⟨hpr, hdvd⟩ := (Nat.mem_primeFactorsList hn).mp hp; h p hpr hdvd⟩,
   fun ⟨hn, h⟩ => ⟨hn, fun p hpr hdvd => h p ((Nat.mem_primeFactorsList hn).mpr ⟨hpr, hdvd⟩)⟩⟩

/-- Exact `z`-rough Ramaré absorption: if `IsRough z a`, then `IsRough z (a * q) ↔ IsRough z q`. -/
theorem rough_indicator_ramare_absorption (z a q : ℕ) (ha : IsRough z a) :
    IsRough z (a * q) ↔ IsRough z q := by
  refine ⟨fun ⟨haq0, haq⟩ =>
    ⟨right_ne_zero_of_mul haq0, fun p hp hdvd => haq p hp (dvd_mul_of_dvd_right hdvd a)⟩,
    fun ⟨hq0, hq⟩ => ⟨mul_ne_zero ha.1 hq0, fun p hp hdvd => ?_⟩⟩
  rcases hp.dvd_mul.mp hdvd with hpa | hpq
  · exact ha.2 p hp hpa
  · exact hq p hp hpq

/-- Computable `ℤ`-valued indicator of `z`-roughness. -/
def roughIndicator (z n : ℕ) : ℤ := if n ≠ 0 ∧ ∀ p ∈ n.primeFactorsList, z < p then 1 else 0

/-- Liouville-twisted `z`-rough indicator `λ(n) · 1_{P⁻(n) > z}`. -/
def roughLiouville (z n : ℕ) : ℤ := (-1 : ℤ) ^ n.primeFactorsList.length * roughIndicator z n

theorem roughLiouville_eq_liouville_mul (z n : ℕ) :
    roughLiouville z n = SieveParity.liouville n * roughIndicator z n := by
  by_cases hn : n = 0
  · simp [roughLiouville, roughIndicator, SieveParity.liouville, hn]
  · simp only [roughLiouville, SieveParity.liouville, hn, ↓reduceIte, cardFactors_apply]

theorem roughIndicator_ramare_absorption (z a q : ℕ) (ha : IsRough z a) :
    roughIndicator z (a * q) = roughIndicator z q := by
  have hiff : (a * q ≠ 0 ∧ ∀ p ∈ (a * q).primeFactorsList, z < p) ↔
      (q ≠ 0 ∧ ∀ p ∈ q.primeFactorsList, z < p) := by
    rw [← isRough_iff_primeFactorsList, ← isRough_iff_primeFactorsList]
    exact rough_indicator_ramare_absorption z a q ha
  simp only [roughIndicator, hiff]

theorem roughLiouville_ramare_absorption (z a q : ℕ) (ha : IsRough z a) :
    roughLiouville z (a * q) = (-1 : ℤ) ^ a.primeFactorsList.length * roughLiouville z q := by
  by_cases hq : q = 0
  · simp [hq, roughLiouville, roughIndicator]
  · simp only [roughLiouville, roughIndicator_ramare_absorption z a q ha]
    have hlen : (a * q).primeFactorsList.length = a.primeFactorsList.length + q.primeFactorsList.length := by
      rw [(Nat.perm_primeFactorsList_mul ha.1 hq).length_eq, List.length_append]
    rw [hlen, pow_add, mul_assoc]

theorem roughLiouville_prime_absorption (z p q : ℕ) (hp : p.Prime) (hpz : z < p) :
    roughLiouville z (p * q) = -roughLiouville z q := by
  have hp_rough : IsRough z p :=
    ⟨hp.ne_zero, fun r hr hrd => by rwa [(Nat.prime_dvd_prime_iff_eq hr hp).mp hrd]⟩
  rw [roughLiouville_ramare_absorption z p q hp_rough, Nat.primeFactorsList_prime hp]; simp

/-! ## 2. Exact `u₀`-Rough Liouville Bridge (`2 P₁ + 2 P₃ = M - L` & `2 P₁ = M - L`) -/

/-- For `u₀ ∈ [3, 5]` (`1 ≤ Ω x ≤ 4`), `P₂` and `P₄` cancel identically: `2 P₁ + 2 P₃ = M - L`. -/
theorem rough_u0_exact_liouville_bridge_le4 {α : Type*} (s : Finset α)
    (w : α → ℝ) (Ω : α → ℕ) (hΩ : ∀ x ∈ s, 1 ≤ Ω x ∧ Ω x ≤ 4) :
    2 * (∑ x ∈ s, if Ω x = 1 then w x else 0) + 2 * (∑ x ∈ s, if Ω x = 3 then w x else 0) =
      (∑ x ∈ s, w x) - (∑ x ∈ s, (-1 : ℝ) ^ (Ω x) * w x) := by
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun x hx => ?_
  obtain ⟨h1, h4⟩ := hΩ x hx; interval_cases h : Ω x <;> norm_num <;> ring

/-- For `u₀ = 3` (`1 ≤ Ω x ≤ 2`), `P₂` cancels identically: `2 P₁ = M - L`. -/
theorem rough_u0_exact_liouville_bridge_le2 {α : Type*} (s : Finset α)
    (w : α → ℝ) (Ω : α → ℕ) (hΩ : ∀ x ∈ s, 1 ≤ Ω x ∧ Ω x ≤ 2) :
    2 * (∑ x ∈ s, if Ω x = 1 then w x else 0) =
      (∑ x ∈ s, w x) - (∑ x ∈ s, (-1 : ℝ) ^ (Ω x) * w x) := by
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun x hx => ?_
  obtain ⟨h1, h2⟩ := hΩ x hx
  rcases (by omega : Ω x = 1 ∨ Ω x = 2) with h | h
  · rw [h]; norm_num; ring
  · rw [h]; norm_num

/-- Threshold corollary: under `1 ≤ Ω ≤ 4`, if `P₃ ≤ c₃ M`, `L ≤ c₀ M`, `c₀ + 2 c₃ < 1`, `0 < M`, then `0 < P₁`. -/
theorem rough_u0_exact_liouville_bridge {α : Type*} (s : Finset α)
    (w : α → ℝ) (Ω : α → ℕ) (c0 c3 : ℝ) (hΩ : ∀ x ∈ s, 1 ≤ Ω x ∧ Ω x ≤ 4)
    (hP3 : (∑ x ∈ s, if Ω x = 3 then w x else 0) ≤ c3 * (∑ x ∈ s, w x))
    (hL : (∑ x ∈ s, (-1 : ℝ) ^ (Ω x) * w x) ≤ c0 * (∑ x ∈ s, w x))
    (hc : c0 + 2 * c3 < 1) (hM : 0 < ∑ x ∈ s, w x) :
    0 < ∑ x ∈ s, if Ω x = 1 then w x else 0 := by
  have hbridge := rough_u0_exact_liouville_bridge_le4 s w Ω hΩ
  nlinarith only [hbridge, hP3, hL, hc, hM]

/-! ## 3. Concrete Prime-Log-Exponent Duals (`4 P₁` and Sharp `6 P₁`) -/

section PrimeLogDuals

open scoped Classical

/-- Count of prime-log exponents `t_i ≤ 1/2` (prime factors in `(N^{1/5}, N^{1/2}]`). -/
noncomputable def m1 (t : List ℝ) : ℕ :=
  (Finset.univ.filter fun i : Fin t.length => t[i] ≤ (1 / 2 : ℝ)).card

/-- Count of index pairs `i < j` with `t_i + t_j < 3/5` (`p_i p_j < N^{3/5}`). -/
noncomputable def m2 (t : List ℝ) : ℕ :=
  (Finset.univ.filter fun p : Fin t.length × Fin t.length => p.1 < p.2 ∧ t[p.1] + t[p.2] < (3 / 5 : ℝ)).card

private lemma m1_eq_sum (t : List ℝ) : m1 t = ∑ i : Fin t.length, if t[i] ≤ (1 / 2 : ℝ) then 1 else 0 := by
  rw [m1, Finset.card_filter]

private lemma m2_eq_sum (t : List ℝ) :
    m2 t = ∑ i : Fin t.length, ∑ j : Fin t.length, if i < j ∧ t[i] + t[j] < (3 / 5 : ℝ) then 1 else 0 := by
  rw [m2, Finset.card_filter, Fintype.sum_prod_type]

private lemma list_sum_gt_length_mul {c : ℝ} :
    ∀ {t : List ℝ}, t ≠ [] → (∀ x ∈ t, c < x) → (t.length : ℝ) * c < t.sum
  | [], hne, _ => (hne rfl).elim
  | [x], _, hgt => by have := hgt x (by simp); simp; linarith
  | x :: y :: rest, _, hgt => by
    have hx := hgt x (by simp)
    have ih := list_sum_gt_length_mul (t := y :: rest) (by simp) (fun z hz => hgt z (by simp [hz]))
    simp only [List.length_cons, List.sum_cons, Nat.cast_add, Nat.cast_one] at ih ⊢; linarith

/-- Any prime-log list `t` with `∀ x ∈ t, 1/5 < x` and `t.sum = 1` has `1 ≤ t.length ≤ 4`. -/
theorem prime_log_list_length_bounds {t : List ℝ}
    (ht_gt : ∀ x ∈ t, (1 / 5 : ℝ) < x) (ht_sum : t.sum = 1) : 1 ≤ t.length ∧ t.length ≤ 4 := by
  have ht_ne : t ≠ [] := by intro h; simp [h] at ht_sum
  have hlt : (t.length : ℝ) * (1 / 5 : ℝ) < t.sum := list_sum_gt_length_mul ht_ne ht_gt
  rw [ht_sum] at hlt
  have hlen5 : t.length < 5 := Nat.cast_lt.mp (show (t.length : ℝ) < (5 : ℕ) by push_cast; linarith)
  have hpos : 0 < t.length := List.length_pos_iff.mpr ht_ne
  omega

private lemma m1_two (a b : ℝ) :
    m1 [a, b] = (if a ≤ (1 / 2 : ℝ) then 1 else 0) + (if b ≤ (1 / 2 : ℝ) then 1 else 0) := by
  rw [m1_eq_sum]; simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Fin.sum_univ_two, Fin.isValue]; rfl

private lemma m2_two (a b : ℝ) : m2 [a, b] = if a + b < (3 / 5 : ℝ) then 1 else 0 := by
  rw [m2_eq_sum]; simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Fin.sum_univ_two,
    Fin.isValue, lt_self_iff_false, false_and, ↓reduceIte, zero_add, add_zero,
    show (0 : Fin 2) < 1 by decide, show ¬ ((1 : Fin 2) < 0) by decide, true_and]; rfl

private lemma m1_three (a b c : ℝ) :
    m1 [a, b, c] = (if a ≤ (1 / 2 : ℝ) then 1 else 0) + (if b ≤ (1 / 2 : ℝ) then 1 else 0) +
      (if c ≤ (1 / 2 : ℝ) then 1 else 0) := by
  rw [m1_eq_sum]; simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Fin.sum_univ_three, Fin.isValue]; rfl

private lemma m2_three (a b c : ℝ) :
    m2 [a, b, c] = (if a + b < (3 / 5 : ℝ) then 1 else 0) + (if a + c < (3 / 5 : ℝ) then 1 else 0) +
      (if b + c < (3 / 5 : ℝ) then 1 else 0) := by
  rw [m2_eq_sum]; simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Fin.sum_univ_three,
    Fin.isValue, lt_self_iff_false, false_and, ↓reduceIte, zero_add, add_zero,
    show (0 : Fin 3) < 1 by decide, show (0 : Fin 3) < 2 by decide, show (1 : Fin 3) < 2 by decide,
    show ¬ ((1 : Fin 3) < 0) by decide, show ¬ ((2 : Fin 3) < 0) by decide,
    show ¬ ((2 : Fin 3) < 1) by decide, true_and]; rfl

private lemma m1_four (a b c d : ℝ) :
    m1 [a, b, c, d] = (if a ≤ (1 / 2 : ℝ) then 1 else 0) + (if b ≤ (1 / 2 : ℝ) then 1 else 0) +
      (if c ≤ (1 / 2 : ℝ) then 1 else 0) + (if d ≤ (1 / 2 : ℝ) then 1 else 0) := by
  rw [m1_eq_sum]; simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Fin.sum_univ_four, Fin.isValue]; rfl

private lemma m2_four (a b c d : ℝ) :
    m2 [a, b, c, d] = (if a + b < (3 / 5 : ℝ) then 1 else 0) + (if a + c < (3 / 5 : ℝ) then 1 else 0) +
      (if a + d < (3 / 5 : ℝ) then 1 else 0) + (if b + c < (3 / 5 : ℝ) then 1 else 0) +
      (if b + d < (3 / 5 : ℝ) then 1 else 0) + (if c + d < (3 / 5 : ℝ) then 1 else 0) := by
  rw [m2_eq_sum]; simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Fin.sum_univ_four,
    Fin.isValue, lt_self_iff_false, false_and, ↓reduceIte, zero_add, add_zero,
    show (0 : Fin 4) < 1 by decide, show (0 : Fin 4) < 2 by decide, show (0 : Fin 4) < 3 by decide,
    show (1 : Fin 4) < 2 by decide, show (1 : Fin 4) < 3 by decide, show (2 : Fin 4) < 3 by decide,
    show ¬ ((1 : Fin 4) < 0) by decide, show ¬ ((2 : Fin 4) < 0) by decide,
    show ¬ ((2 : Fin 4) < 1) by decide, show ¬ ((3 : Fin 4) < 0) by decide,
    show ¬ ((3 : Fin 4) < 1) by decide, show ¬ ((3 : Fin 4) < 2) by decide, true_and]
  change (((if a + b < 3 / 5 then 1 else 0) + (if a + c < 3 / 5 then 1 else 0) +
      (if a + d < 3 / 5 then 1 else 0)) + ((if b + c < 3 / 5 then 1 else 0) +
      (if b + d < 3 / 5 then 1 else 0)) + (if c + d < 3 / 5 then 1 else 0)) = _
  omega

/-- Exact characterization of `(m1 t, m2 t)` for all `t.length ∈ {1, 2, 3, 4}` (`1/5 < x`, `t.sum = 1`). -/
theorem prime_log_list_cases {t : List ℝ}
    (ht_gt : ∀ x ∈ t, (1 / 5 : ℝ) < x) (ht_sum : t.sum = 1) :
    (t.length = 1 → m1 t = 0 ∧ m2 t = 0) ∧ (t.length = 2 → 1 ≤ m1 t ∧ m2 t = 0) ∧
    (t.length = 3 → 2 ≤ m1 t ∧ 2 * m2 t + 6 ≤ 4 * m1 t) ∧ (t.length = 4 → m1 t = 4 ∧ m2 t = 6) := by
  have hlen := prime_log_list_length_bounds ht_gt ht_sum
  match t with
  | [] => simp at ht_sum
  | [a] =>
    have ha : a = 1 := by simpa using ht_sum
    refine ⟨fun _ => ⟨?_, ?_⟩, by simp, by simp, by simp⟩
    · rw [m1_eq_sum]; simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Fin.sum_univ_one, Fin.isValue]
      change (if a ≤ 1 / 2 then 1 else 0) = 0; simp only [show ¬ (a ≤ 1 / 2) by linarith, ↓reduceIte]
    · rw [m2_eq_sum]; simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Fin.sum_univ_one,
        lt_self_iff_false, false_and, ↓reduceIte]
  | [a, b] =>
    have hab : a + b = 1 := by simpa [add_assoc] using ht_sum
    refine ⟨by simp, fun _ => ⟨by rw [m1_two]; split_ifs <;> linarith,
      by rw [m2_two]; split_ifs <;> linarith⟩, by simp, by simp⟩
  | [a, b, c] =>
    have ha := ht_gt a (by simp); have hb := ht_gt b (by simp); have hc := ht_gt c (by simp)
    have habc : a + b + c = 1 := by simpa [add_assoc] using ht_sum
    refine ⟨by simp, by simp, fun _ => ?_, by simp⟩
    rw [m1_three, m2_three]
    by_cases ha' : a ≤ (1 / 2 : ℝ) <;> by_cases hb' : b ≤ (1 / 2 : ℝ) <;> by_cases hc' : c ≤ (1 / 2 : ℝ)
    · simp only [ha', hb', hc', ↓reduceIte]; split_ifs <;> omega
    · simp only [ha', hb', hc', show a + b < 3 / 5 by linarith, show ¬ (a + c < 3 / 5) by linarith,
        show ¬ (b + c < 3 / 5) by linarith, ↓reduceIte]; omega
    · simp only [ha', hb', hc', show ¬ (a + b < 3 / 5) by linarith, show a + c < 3 / 5 by linarith,
        show ¬ (b + c < 3 / 5) by linarith, ↓reduceIte]; omega
    · linarith
    · simp only [ha', hb', hc', show ¬ (a + b < 3 / 5) by linarith, show ¬ (a + c < 3 / 5) by linarith,
        show b + c < 3 / 5 by linarith, ↓reduceIte]; omega
    · linarith
    · linarith
    · linarith
  | [a, b, c, d] =>
    have ha := ht_gt a (by simp); have hb := ht_gt b (by simp)
    have hc := ht_gt c (by simp); have hd := ht_gt d (by simp)
    have habcd : a + b + c + d = 1 := by simpa [add_assoc] using ht_sum
    refine ⟨by simp, by simp, by simp, fun _ => ⟨?_, ?_⟩⟩
    · rw [m1_four]; simp only [show a ≤ 1 / 2 by linarith, show b ≤ 1 / 2 by linarith,
        show c ≤ 1 / 2 by linarith, show d ≤ 1 / 2 by linarith, ↓reduceIte]
    · rw [m2_four]; simp only [show a + b < 3 / 5 by linarith, show a + c < 3 / 5 by linarith,
        show a + d < 3 / 5 by linarith, show b + c < 3 / 5 by linarith,
        show b + d < 3 / 5 by linarith, show c + d < 3 / 5 by linarith, ↓reduceIte]
  | _ :: _ :: _ :: _ :: _ :: _ => simp at hlen; omega

/-- Pointwise `4 P₁` and sharp `6 P₁` dual kernel inequalities on any valid prime-log list `t`. -/
theorem prime_log_list_pointwise_duals {t : List ℝ}
    (ht_gt : ∀ x ∈ t, (1 / 5 : ℝ) < x) (ht_sum : t.sum = 1) :
    (3 - 2 * (m1 t : ℝ) - (-1 : ℝ) ^ t.length ≤ if t.length = 1 then 4 else 0) ∧
    (5 - 4 * (m1 t : ℝ) + 2 * (m2 t : ℝ) - (-1 : ℝ) ^ t.length ≤ if t.length = 1 then 6 else 0) := by
  obtain ⟨h1, h4⟩ := prime_log_list_length_bounds ht_gt ht_sum
  obtain ⟨hc1, hc2, hc3, hc4⟩ := prime_log_list_cases ht_gt ht_sum
  interval_cases hlen : t.length
  · obtain ⟨hm1, hm2⟩ := hc1 rfl; rw [hm1, hm2]; norm_num
  · obtain ⟨hm1, hm2⟩ := hc2 rfl; have : (1 : ℝ) ≤ m1 t := by exact_mod_cast hm1
    rw [hm2]; norm_num; constructor <;> linarith
  · obtain ⟨hm1, hm2⟩ := hc3 rfl; have : (2 : ℝ) ≤ m1 t := by exact_mod_cast hm1
    have : (2 : ℝ) * m2 t + 6 ≤ 4 * m1 t := by exact_mod_cast hm2
    norm_num; constructor <;> linarith
  · obtain ⟨hm1, hm2⟩ := hc4 rfl; rw [hm1, hm2]; norm_num

/-- Exact zero-slack witnesses for the sharp `6 P₁` dual at `Ω = 2` (`a < 1/2 < b`) and `Ω = 4`. -/
theorem weighted_sieve_6P1_zero_slack_cases :
    (∀ a b : ℝ, (1 / 5 : ℝ) < a → (1 / 5 : ℝ) < b → a + b = 1 → a < 1 / 2 →
      5 - 4 * (m1 [a, b] : ℝ) + 2 * (m2 [a, b] : ℝ) - (-1 : ℝ) ^ [a, b].length = 0) ∧
    (∀ t : List ℝ, (∀ x ∈ t, (1 / 5 : ℝ) < x) → t.sum = 1 → t.length = 4 →
      5 - 4 * (m1 t : ℝ) + 2 * (m2 t : ℝ) - (-1 : ℝ) ^ t.length = 0) := by
  refine ⟨fun a b _ha _hb hab ha_lt => ?_, fun t ht_gt ht_sum hlen4 => ?_⟩
  · have hm1 : m1 [a, b] = 1 := by
      rw [m1_two]; simp only [le_of_lt ha_lt, show ¬ (b ≤ 1 / 2) by linarith, ↓reduceIte]
    have hm2 : m2 [a, b] = 0 := by rw [m2_two]; simp only [show ¬ (a + b < 3 / 5) by linarith, ↓reduceIte]
    rw [hm1, hm2]; simp; norm_num
  · obtain ⟨hm1, hm2⟩ := (prime_log_list_cases ht_gt ht_sum).2.2.2 hlen4
    rw [hm1, hm2, hlen4]; norm_num

/-- Front C's `4 P₁` weighted-sieve inequality (`4 P₁ ≥ 3 M - 2 S₁ - L`) from prime-log lists. -/
theorem weighted_sieve_4P1_inequality {α : Type*} (s : Finset α) (w : α → ℝ) (t : α → List ℝ)
    (hw : ∀ x ∈ s, 0 ≤ w x) (ht_gt : ∀ x ∈ s, ∀ y ∈ t x, (1 / 5 : ℝ) < y) (ht_sum : ∀ x ∈ s, (t x).sum = 1) :
    3 * (∑ x ∈ s, w x) - 2 * (∑ x ∈ s, (m1 (t x) : ℝ) * w x) - (∑ x ∈ s, (-1 : ℝ) ^ (t x).length * w x) ≤
      4 * (∑ x ∈ s, if (t x).length = 1 then w x else 0) := by
  calc _ = ∑ x ∈ s, (3 - 2 * (m1 (t x) : ℝ) - (-1 : ℝ) ^ (t x).length) * w x := by
          simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun _ _ => by ring
    _ ≤ ∑ x ∈ s, (if (t x).length = 1 then (4 : ℝ) else 0) * w x :=
          Finset.sum_le_sum fun x hx => mul_le_mul_of_nonneg_right
            (prime_log_list_pointwise_duals (ht_gt x hx) (ht_sum x hx)).1 (hw x hx)
    _ = _ := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by split_ifs <;> ring

/-- Sharp `6 P₁` weighted-sieve dual (`6 P₁ ≥ 5 M - 4 S₁ + 2 S₂ - L`) from prime-log lists. -/
theorem weighted_sieve_6P1_sharp_dual {α : Type*} (s : Finset α) (w : α → ℝ) (t : α → List ℝ)
    (hw : ∀ x ∈ s, 0 ≤ w x) (ht_gt : ∀ x ∈ s, ∀ y ∈ t x, (1 / 5 : ℝ) < y) (ht_sum : ∀ x ∈ s, (t x).sum = 1) :
    5 * (∑ x ∈ s, w x) - 4 * (∑ x ∈ s, (m1 (t x) : ℝ) * w x) + 2 * (∑ x ∈ s, (m2 (t x) : ℝ) * w x) -
        (∑ x ∈ s, (-1 : ℝ) ^ (t x).length * w x) ≤
      6 * (∑ x ∈ s, if (t x).length = 1 then w x else 0) := by
  calc _ = ∑ x ∈ s, (5 - 4 * (m1 (t x) : ℝ) + 2 * (m2 (t x) : ℝ) - (-1 : ℝ) ^ (t x).length) * w x := by
          simp only [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
          exact Finset.sum_congr rfl fun _ _ => by ring
    _ ≤ ∑ x ∈ s, (if (t x).length = 1 then (6 : ℝ) else 0) * w x :=
          Finset.sum_le_sum fun x hx => mul_le_mul_of_nonneg_right
            (prime_log_list_pointwise_duals (ht_gt x hx) (ht_sum x hx)).2 (hw x hx)
    _ = _ := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by split_ifs <;> ring

/-- Abstract `4 P₁` weighted-sieve inequality for `(Ω, m₁)` with `Ω - 1 ≤ m₁` on `1 ≤ Ω ≤ 4`. -/
theorem weighted_sieve_4P1_abstract {α : Type*} (s : Finset α) (w : α → ℝ) (Ω m₁ : α → ℕ)
    (hw : ∀ x ∈ s, 0 ≤ w x) (hΩ : ∀ x ∈ s, 1 ≤ Ω x ∧ Ω x ≤ 4) (hm1 : ∀ x ∈ s, Ω x - 1 ≤ m₁ x) :
    3 * (∑ x ∈ s, w x) - 2 * (∑ x ∈ s, (m₁ x : ℝ) * w x) - (∑ x ∈ s, (-1 : ℝ) ^ (Ω x) * w x) ≤
      4 * (∑ x ∈ s, if Ω x = 1 then w x else 0) := by
  calc _ = ∑ x ∈ s, (3 - 2 * (m₁ x : ℝ) - (-1 : ℝ) ^ (Ω x)) * w x := by
          simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun _ _ => by ring
    _ ≤ ∑ x ∈ s, (if Ω x = 1 then (4 : ℝ) else 0) * w x := by
          refine Finset.sum_le_sum fun x hx => mul_le_mul_of_nonneg_right ?_ (hw x hx)
          obtain ⟨h1, h4⟩ := hΩ x hx; have hm := hm1 x hx
          interval_cases h : Ω x
          · have : (0 : ℝ) ≤ m₁ x := Nat.cast_nonneg _; norm_num; linarith
          · have : (1 : ℝ) ≤ m₁ x := (by exact_mod_cast (by omega : 1 ≤ m₁ x)); norm_num; linarith
          · have : (2 : ℝ) ≤ m₁ x := (by exact_mod_cast (by omega : 2 ≤ m₁ x)); norm_num; linarith
          · have : (3 : ℝ) ≤ m₁ x := (by exact_mod_cast (by omega : 3 ≤ m₁ x)); norm_num; linarith
    _ = _ := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by split_ifs <;> ring

end PrimeLogDuals

/-! ## 4. Selberg Even-Support Adversary Obstruction -/

/-- Any non-negative weight `w` supported solely on even `Ω` has `P₁ = 0` and `L = M`. -/
theorem selberg_even_adversary_obstruction {α : Type*} (s : Finset α)
    (w : α → ℝ) (Ω : α → ℕ) (hw : ∀ x ∈ s, 0 ≤ w x)
    (heven : ∀ x ∈ s, w x ≠ 0 → Even (Ω x)) :
    (∑ x ∈ s, if Ω x = 1 then w x else 0) = 0 ∧
    (∑ x ∈ s, (-1 : ℝ) ^ (Ω x) * w x) = (∑ x ∈ s, w x) ∧
    0 ≤ ∑ x ∈ s, w x := by
  refine ⟨?_, ?_, Finset.sum_nonneg hw⟩
  · refine Finset.sum_eq_zero fun x hx => ?_
    split_ifs with h1
    · by_contra hne; have hev := heven x hx hne; rw [h1] at hev; exact Nat.not_even_one hev
    · rfl
  · refine Finset.sum_congr rfl fun x hx => ?_
    by_cases h0 : w x = 0
    · simp [h0]
    · obtain ⟨k, hk⟩ := heven x hx h0; rw [hk, ← two_mul, pow_mul]; norm_num

end SieveParity.WeightedSieveDualsAndRoughChowla
