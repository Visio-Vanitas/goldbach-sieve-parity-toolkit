import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.NumberTheory.ArithmeticFunction.Liouville
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic

set_option autoImplicit false
set_option relaxedAutoImplicit false

open scoped BigOperators

namespace ZArith

/-- Full finite inclusion–exclusion, with no size cutoff coupled to a factor. -/
theorem exceptional_powerset_expansion {ι : Type*} [DecidableEq ι]
    (s : Finset ι) (t : ι → ℝ) :
    (∏ i ∈ s, (1 - t i)) =
      ∑ u ∈ s.powerset, (-1 : ℝ) ^ u.card * ∏ i ∈ u, t i := by
  simpa using Finset.prod_sub (fun _ : ι => (1 : ℝ)) t s

/-- Exact exceptional/typical partition; no analytic input. -/
theorem finite_exceptional_split {ι : Type*} (s : Finset ι) (w e : ι → ℝ) :
    (∑ x ∈ s, w x) =
      (∑ x ∈ s, w x * e x) + (∑ x ∈ s, w x * (1 - e x)) := by
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x _
  ring

/-- Equation (6.2), with `a` the product of the factor exceptional weights. -/
theorem reflected_three_way_partition (a t : ℝ) :
    1 = (1 - t) * a + (1 - a) + t * a := by ring

theorem finite_three_way_split {ι : Type*} (s : Finset ι) (w e t : ι → ℝ) :
    (∑ x ∈ s, w x) =
      (∑ x ∈ s, w x * ((1 - t x) * e x)) +
      (∑ x ∈ s, w x * (1 - e x)) + (∑ x ∈ s, w x * (t x * e x)) := by
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x _
  ring

/-- Cauchy–Schwarz used after Ramaré decoupling, in squared form. -/
theorem ramare_cauchy_schwarz {ι : Type*} (s : Finset ι) (a b : ι → ℝ) :
    (∑ q ∈ s, a q * b q) ^ 2 ≤
      (∑ q ∈ s, a q ^ 2) * (∑ q ∈ s, b q ^ 2) :=
  Finset.sum_mul_sq_le_sq_mul_sq s a b

/-- Summation of the dyadic boxes, retaining their exact individual budgets. -/
theorem dyadic_box_bound {ι : Type*} (s : Finset ι) (a budget : ι → ℝ)
    (h : ∀ i ∈ s, |a i| ≤ budget i) :
    |∑ i ∈ s, a i| ≤ ∑ i ∈ s, budget i :=
  (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum h)

/-- Multiplicative sign on pairwise coprime factors (the algebra behind (4.2)). -/
theorem moebius_product_of_pairwise_coprime {ι : Type*} (s : Finset ι) (m : ι → ℕ)
    (h : (s : Set ι).Pairwise (fun i j => (m i).Coprime (m j))) :
    ArithmeticFunction.moebius (∏ i ∈ s, m i) =
      ∏ i ∈ s, ArithmeticFunction.moebius (m i) :=
  ArithmeticFunction.isMultiplicative_moebius.map_prod m s h

/-- Small smooth part forces the rough factor above the balancing threshold. -/
theorem rough_factor_lower_bound (m s u lower cutoff : ℝ)
    (hs : 0 < s) (hfactor : m = s * u) (hm : lower * cutoff ≤ m)
    (hcut : s ≤ cutoff) (hlower : 0 ≤ lower) : lower ≤ u := by
  have h : lower * s ≤ s * u := by
    calc
      lower * s ≤ lower * cutoff := mul_le_mul_of_nonneg_left hcut hlower
      _ ≤ s * u := hfactor ▸ hm
  nlinarith only [h, hs]

end ZArith
