import ZArith.EndToEndGRH
import ZArith.MultilinearSums
import ZArith.AsymptoticAssembly

set_option autoImplicit false
set_option relaxedAutoImplicit false

open scoped BigOperators

namespace ZArith

structure WindowParameters (k : ℕ) where
  M : Fin k → ℝ
  Δ : ℝ

structure ChowlaParameters (k : ℕ) where
  M : Fin k → ℝ
  liouville : Bool

def admissible2A (k : ℕ) (ε : ℝ) (_H : ℕ) (_b : Bool) : Prop :=
  1 ≤ k ∧ 0 < ε ∧ ε < 1

def admissible2B (k : ℕ) (δ ε : ℝ) (H : ℕ) (p : WindowParameters k) : Prop :=
  2 ≤ k ∧ 0 < δ ∧ δ ≤ 1 / (k : ℝ) ∧ 0 < ε ∧ ε < 1 ∧ 2 ≤ p.Δ ∧
    ∀ i, (H : ℝ) ^ δ ≤ p.M i

def admissible2C (k : ℕ) (δ ε : ℝ) (H : ℕ) (p : ChowlaParameters k) : Prop :=
  1 ≤ k ∧ 0 < δ ∧ δ ≤ 1 / (k : ℝ) ∧ 0 < ε ∧ ε < 1 ∧
    (∀ i, (H : ℝ) ^ δ ≤ p.M i) ∧ (∏ i, p.M i) < H

/-- Theorem 2A analysis contract; e is the factor exceptional indicator.
The contract is stronger than ReflectedTypeIIBilinear and is explicitly assumed. -/
abbrev TitchmarshAnalyticInput (e : ℕ → ℕ → ℝ) (k : ℕ) (ε : ℝ) : Prop :=
  SplitAnalyticInput ReflectedTypeIIBilinear (admissible2A k ε)
    (fun H b => titchmarshSum k H b) (fun H b => titchmarshExceptional e k H b)
    (fun H _ => scale2A k ε H)

abbrev NarrowWindowAnalyticInput (e : ℕ → ℕ → ℝ) (k : ℕ) (δ ε : ℝ) : Prop :=
  SplitAnalyticInput ReflectedTypeIIBilinear (admissible2B k δ ε)
    (fun H p => narrowWindowSum k H p.M p.Δ)
    (fun H p => narrowWindowExceptional e k H p.M p.Δ)
    (fun H p => scale2B k ε p.Δ H)

abbrev MultilinearAnalyticInput (e : ℕ → ℕ → ℝ) (k : ℕ) (δ ε : ℝ) : Prop :=
  SplitAnalyticInput ReflectedTypeIIBilinear (admissible2C k δ ε)
    (fun H p => multilinearSum k H p.M p.liouville)
    (fun H p => multilinearExceptional e k H p.M p.liouville)
    (fun H _ => scale2C k ε H)

/-- Theorem 2A: exact arithmetic target, conditional on the displayed analysis contract. -/
theorem signed_titchmarsh_of_inputs (e : ℕ → ℕ → ℝ) (k : ℕ) (ε : ℝ)
    (hGRH : DirichletGRH) (input : TitchmarshAnalyticInput e k ε) :
    EventualBound (admissible2A k ε) (fun H b => titchmarshSum k H b)
      (fun H _ => scale2A k ε H) :=
  bound_of_split_inputs input (reflected_type_ii_of_grh hGRH)

/-- Theorem 2B: constants are uniform in all admissible M and Δ. -/
theorem narrow_window_shifted_primes_of_inputs (e : ℕ → ℕ → ℝ) (k : ℕ) (δ ε : ℝ)
    (hGRH : DirichletGRH) (input : NarrowWindowAnalyticInput e k δ ε) :
    EventualBound (admissible2B k δ ε) (fun H p => narrowWindowSum k H p.M p.Δ)
      (fun H p => scale2B k ε p.Δ H) :=
  bound_of_split_inputs input (reflected_type_ii_of_grh hGRH)

/-- Theorem 2C: includes both parity signs; the k=1 base case is part of the input. -/
theorem multilinear_reflected_chowla_of_inputs (e : ℕ → ℕ → ℝ) (k : ℕ) (δ ε : ℝ)
    (hGRH : DirichletGRH) (input : MultilinearAnalyticInput e k δ ε) :
    EventualBound (admissible2C k δ ε) (fun H p => multilinearSum k H p.M p.liouville)
      (fun H _ => scale2C k ε H) :=
  bound_of_split_inputs input (reflected_type_ii_of_grh hGRH)

/-- The small complementary-factor tail in Corollary 2B.1, with multiplicity. -/
noncomputable def fordSmallTail (H : ℕ) : ℝ := by
  classical
  exact ∑ p ∈ (Finset.range H).filter Nat.Prime,
    (ArithmeticFunction.moebius (H - p) : ℝ) *
      (((H - p).divisors.filter fun d : ℕ =>
        Real.sqrt H ≤ (d : ℝ) ∧ (d : ℝ) ≤ 2 * Real.sqrt H ∧
        ((H - p) / d : ℕ) < Real.sqrt H / Real.log (H : ℝ) ^ (3 : ℕ)).card : ℝ)

/-- Divisibility-weighted extension, dyadic cover, coprimality restoration and prime
count conversion are additional analysis inputs. Plain 2B does not imply this contract. -/
abbrev FordAnalyticInput (ε : ℝ) : Prop :=
  SplitAnalyticInput ReflectedTypeIIBilinear (fun _ (_ : Unit) => 0 < ε ∧ ε < 1)
    (fun H _ => fordSum H) (fun H _ => fordSmallTail H) (fun H _ => scaleFord ε H)

/-- Corollary 2B.1, multiplicity-weighted only. -/
theorem ford_multiplicity_parity_of_inputs (ε : ℝ) (hGRH : DirichletGRH)
    (input : FordAnalyticInput ε) :
    EventualBound (fun _ (_ : Unit) => 0 < ε ∧ ε < 1)
      (fun H _ => fordSum H) (fun H _ => scaleFord ε H) :=
  bound_of_split_inputs input (reflected_type_ii_of_grh hGRH)

/-- The finite dyadic deduction used by FordAnalyticInput, including an explicit tail. -/
theorem ford_dyadic_reduction {ι : Type*} (s : Finset ι) (box budget : ι → ℝ)
    (H : ℕ) (tail tailBudget totalBudget : ℝ)
    (hid : fordSum H = tail + ∑ i ∈ s, box i)
    (htail : |tail| ≤ tailBudget) (hbox : ∀ i ∈ s, |box i| ≤ budget i)
    (hbudget : tailBudget + ∑ i ∈ s, budget i ≤ totalBudget) :
    |fordSum H| ≤ totalBudget := by
  rw [hid]
  exact (abs_add_le _ _).trans
    ((add_le_add htail (dyadic_box_bound s box budget hbox)).trans hbudget)

end ZArith
