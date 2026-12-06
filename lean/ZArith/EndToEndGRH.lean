import ZArith.PrimeRoughReflectedChowla
import GoldbachChowlaUpstream.ChowlaMajorArcBilinearForm
import GoldbachChowlaUpstream.ChowlaHadicBadStateRemoval
import GoldbachChowlaUpstream.ChowlaHadicMomentTransfer
import GoldbachChowlaUpstream.ChowlaRelativeMomentContraction
import GoldbachChowla.Reductions.Stage2TypicalSplit
import GoldbachChowla.Reductions.Stage3MinorSplit

set_option autoImplicit false
set_option relaxedAutoImplicit false

open scoped BigOperators Classical

namespace ZArith

/-- Dirichlet GRH (half-plane non-vanishing of `DirichletCharacter.LFunction`, matching
`lsernau/grh-lean`'s `DirichletLNonvanishingRightOfHalf` and `GoldbachChowla.DirichletGRH`). -/
abbrev DirichletGRH : Prop := ChowlaMajorArcRM.DirichletGRH

/-- Full reflected Type II bilinear bound assembled end-to-end from explicit `DirichletGRH`
plus the unconditional Stage-3 $H$-adic minor-arc determinant engine. -/
theorem reflected_type_ii_of_grh (hGRH : DirichletGRH) : ReflectedTypeIIBilinear :=
  GoldbachChowlaTypicalSplit.typeII_bilinear_of_major_minor
    (Conjectures.Goldbach.ChowlaMajorArcBilinearForm hGRH)
    (GoldbachChowlaMinorSplit.minor_arc_determinant_of_split
      Conjectures.Goldbach.ChowlaHadicBadStateRemoval
      Conjectures.Goldbach.ChowlaHadicMomentTransfer
      Conjectures.Goldbach.ChowlaRelativeMomentContraction)

/-- **End-to-End Theorem 1A under Explicit `DirichletGRH` (Pure-ℤ Single-Fixed-H Prime–Rough
Reflected Goldbach–Chowla Below `H / (log H)²`)**:
For every `ε ∈ (0, 1)`, uniformly over all sufficiently large even `H` (including primorials)
and every dyadic prime band `W² ≤ M₂ ≤ H / (4 W²)` (including the balanced scale `M₂ ≍ H^{1/2}`),
both the Liouville (`isLiouville = true`) and Möbius (`isLiouville = false`) sums satisfy
`|∑_{m ∈ (W², H), z-rough} ∑_{p ∈ (M₂, 2M₂] prime, m p < H} μ(m) g(H - m p)| ≤ C * H / (log H)^(9/4 - ε) = o(H / (log H)²)`.
Kernel dependencies are audited in `AxiomsAudit.lean`. -/
theorem prime_rough_reflected_chowla_of_grh (hGRH : DirichletGRH) :
    ∀ ε : ℝ, 0 < ε → ε < 1 →
      ∃ C : ℝ, 0 < C ∧ ∃ H₀ : ℕ, 4 ≤ H₀ ∧ ∀ H ≥ H₀, Even H →
        let L := Real.log (H : ℝ)
        let z := Real.exp (L ^ ((3 : ℝ) / 4))
        let W := ⌊(H : ℝ) ^ ((1 : ℝ) / 100)⌋₊
        ∀ M₂ : ℕ, W ^ 2 ≤ M₂ → 4 * M₂ * W ^ 2 ≤ H →
        ∀ isLiouville : Bool,
          |∑ m ∈ (Finset.Ioo (W ^ 2) H).filter (fun m => m = 1 ∨ z < (m.minFac : ℝ)),
            ∑ p ∈ ((Finset.Ioc M₂ (2 * M₂)).filter Nat.Prime).filter (fun p => m * p < H),
              (ArithmeticFunction.moebius m : ℝ) *
                (if isLiouville then (ArithmeticFunction.liouville (H - m * p) : ℝ)
                 else (ArithmeticFunction.moebius (H - m * p) : ℝ))| ≤
            C * (H : ℝ) / L ^ (9 / 4 - ε) :=
  prime_rough_reflected_chowla_of_type_ii (reflected_type_ii_of_grh hGRH)

/-- **End-to-End Theorem 1B under Explicit `DirichletGRH` (Pure-ℤ Single-Fixed-H `z`-Rough × `z`-Rough
3-Factor Reflected Goldbach–Chowla)**:
`|∑_{m ∈ (W², H), z-rough} ∑_{r ∈ (M₂, 2M₂], z-rough, m r < H} μ(m) μ(r) g(H - m r)| ≤ C * H / (log H)^(2 - ε)`.
Kernel dependencies are audited in `AxiomsAudit.lean`. -/
theorem rough_rough_reflected_chowla_of_grh (hGRH : DirichletGRH) :
    ∀ ε : ℝ, 0 < ε → ε < 1 →
      ∃ C : ℝ, 0 < C ∧ ∃ H₀ : ℕ, 4 ≤ H₀ ∧ ∀ H ≥ H₀, Even H →
        let L := Real.log (H : ℝ)
        let z := Real.exp (L ^ ((3 : ℝ) / 4))
        let W := ⌊(H : ℝ) ^ ((1 : ℝ) / 100)⌋₊
        ∀ M₂ : ℕ, W ^ 2 ≤ M₂ → 4 * M₂ * W ^ 2 ≤ H →
        ∀ isLiouville : Bool,
          |∑ m ∈ (Finset.Ioo (W ^ 2) H).filter (fun m => m = 1 ∨ z < (m.minFac : ℝ)),
            ∑ r ∈ ((Finset.Ioc M₂ (2 * M₂)).filter (fun r => r = 1 ∨ z < (r.minFac : ℝ))).filter (fun r => m * r < H),
              (ArithmeticFunction.moebius m : ℝ) * (ArithmeticFunction.moebius r : ℝ) *
                (if isLiouville then (ArithmeticFunction.liouville (H - m * r) : ℝ)
                 else (ArithmeticFunction.moebius (H - m * r) : ℝ))| ≤
            C * (H : ℝ) / L ^ (2 - ε) :=
  rough_rough_reflected_chowla_of_type_ii (reflected_type_ii_of_grh hGRH)

end ZArith

#print axioms ZArith.prime_rough_reflected_chowla_of_grh
#print axioms ZArith.rough_rough_reflected_chowla_of_grh
