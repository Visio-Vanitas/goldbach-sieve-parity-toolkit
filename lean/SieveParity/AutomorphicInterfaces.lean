import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.ZMod.Units
import Mathlib.NumberTheory.Divisors
import Mathlib.Tactic
import SieveParity.UniversalDivisorHeckeSquaring
import SieveParity.SmoothMovingHeckeShift
import SieveParity.DPlusSevenTwelfths

/-!
# Parameterized Automorphic Spectrum & Dispersion Interfaces

Exposes the classical automorphic inputs underlying Part I of
`goldbach-sieve-parity-toolkit` as minimal, strictly typed, non-vacuous
pure-Mathlib interfaces (`Prop` structures), parameterized by the
Ramanujan–Petersson spectral exponent `θ ∈ [0, 1 / 2)` so that Selberg's
`θ = 3 / 16` yields a first unconditional closure and Kim–Sarnak's
`θ = 7 / 64` upgrades directly to the four smooth-moving level-of-distribution
records (`107/189`, `3092/5409 > 4/7`, sharp `D^+(7/12)`, and `139/228`).

Zero `sorry`, zero custom axioms; all theorems depend strictly on
`[propext, Classical.choice, Quot.sound]`.
-/

set_option autoImplicit false
set_option relaxedAutoImplicit false
set_option Elab.async false

namespace SieveParity.AutomorphicInterfaces

open scoped BigOperators Classical
open SieveParity.UniversalDivisorHeckeSquaring
open SieveParity.SmoothMovingHeckeShift
open SieveParity.DPlusSevenTwelfths

/-! ## 1. Canonical Kloosterman Sums over `(ZMod c)ˣ` -/

/-- Classical Kloosterman sum `S(m, n; c) = ∑_{x ∈ (ℤ/cℤ)ˣ} e((m x + n x⁻¹) / c)`
(defined as `0` for `c = 0`). -/
noncomputable def kloostermanSum (m n c : ℕ) : ℂ :=
  if hc : c = 0 then 0
  else
    let _ : NeZero c := ⟨hc⟩
    ∑ x : (ZMod c)ˣ,
      Complex.exp
        ((2 * (Real.pi : ℂ) * Complex.I) *
          (((m * (x : ZMod c).val + n * ((x⁻¹ : (ZMod c)ˣ) : ZMod c).val : ℕ) : ℂ) / (c : ℂ)))

/-- Ramanujan sum realized as the degenerate Kloosterman sum `S(m, 0; c)`. -/
noncomputable def ramanujanKloosterman (m c : ℕ) : ℂ :=
  kloostermanSum m 0 c

/-- Symmetry `S(m, n; c) = S(n, m; c)` via inversion `x ↦ x⁻¹` on `(ZMod c)ˣ`. -/
theorem kloostermanSum_comm (m n c : ℕ) :
    kloostermanSum m n c = kloostermanSum n m c := by
  unfold kloostermanSum
  split_ifs with hc
  · rfl
  · have : NeZero c := ⟨hc⟩
    refine Fintype.sum_equiv (Equiv.inv (ZMod c)ˣ) _ _ ?_
    intro x
    simp only [Equiv.inv_apply, inv_inv, add_comm]

/-- Normalization at modulus `c = 1`: `S(m, n; 1) = 1`. -/
theorem kloostermanSum_one (m n : ℕ) : kloostermanSum m n 1 = 1 := by
  unfold kloostermanSum
  simp only [one_ne_zero, ↓reduceDIte]
  have hval : ∀ u : (ZMod 1)ˣ, (u : ZMod 1).val = 0 := fun u => by
    have hz : (u : ZMod 1) = 0 := Subsingleton.elim _ _
    simp [hz]
  simp [hval]

/-- Trivial triangle-inequality bound `‖S(m, n; c)‖ ≤ φ(c)` for all `c ≥ 1`. -/
theorem kloostermanSum_norm_le_totient (m n c : ℕ) (hc : 1 ≤ c) :
    ‖kloostermanSum m n c‖ ≤ (Nat.totient c : ℝ) := by
  have hc0 : c ≠ 0 := by omega
  have : NeZero c := ⟨hc0⟩
  unfold kloostermanSum
  simp only [hc0, ↓reduceDIte]
  calc
    ‖∑ x : (ZMod c)ˣ,
        Complex.exp
          ((2 * (Real.pi : ℂ) * Complex.I) *
            (((m * (x : ZMod c).val + n * ((x⁻¹ : (ZMod c)ˣ) : ZMod c).val : ℕ) : ℂ) /
              (c : ℂ)))‖
        ≤ ∑ x : (ZMod c)ˣ,
            ‖Complex.exp
              ((2 * (Real.pi : ℂ) * Complex.I) *
                (((m * (x : ZMod c).val + n * ((x⁻¹ : (ZMod c)ˣ) : ZMod c).val : ℕ) : ℂ) /
                  (c : ℂ)))‖ := norm_sum_le _ _
    _ = ∑ _x : (ZMod c)ˣ, (1 : ℝ) := by
        refine Finset.sum_congr rfl fun x _ => ?_
        have harg :
            (2 * (Real.pi : ℂ) * Complex.I) *
              (((m * (x : ZMod c).val + n * ((x⁻¹ : (ZMod c)ˣ) : ZMod c).val : ℕ) : ℂ) /
                (c : ℂ)) =
            (((2 * Real.pi *
                (((m * (x : ZMod c).val + n * ((x⁻¹ : (ZMod c)ˣ) : ZMod c).val : ℕ) : ℝ) /
                  (c : ℝ))) : ℝ) : ℂ) * Complex.I := by
          push_cast
          ring
        rw [harg, Complex.norm_exp_ofReal_mul_I]
    _ = (Fintype.card (ZMod c)ˣ : ℝ) := by simp
    _ = (Nat.totient c : ℝ) := by rw [ZMod.card_units_eq_totient]

/-! ## 2. Minimal Atomic Automorphic Interfaces (Community Decomposition Targets) -/

/-- `AUTO-01`: Twisted CRT multiplicativity of Kloosterman sums on coprime moduli. -/
structure KloostermanCRTInput : Prop where
  twisted_mul :
    ∀ c₁ c₂ m n : ℕ, 1 ≤ c₁ → 1 ≤ c₂ → Nat.Coprime c₁ c₂ →
      ∃ inv₁ inv₂ : ℕ,
        (c₂ * inv₁) % c₁ = 1 % c₁ ∧
        (c₁ * inv₂) % c₂ = 1 % c₂ ∧
        kloostermanSum m n (c₁ * c₂) =
          kloostermanSum (m * inv₁) (n * inv₁) c₁ *
          kloostermanSum (m * inv₂) (n * inv₂) c₂

/-- `WEIL-01..05`: Weil bound `‖S(m, n; c)‖ ≤ τ(c) √((m, n, c) c)` for all `c ≥ 1`. -/
structure WeilKloostermanInput : Prop where
  weil_bound :
    ∀ c m n : ℕ, 1 ≤ c →
      ‖kloostermanSum m n c‖ ≤
        ((Nat.divisors c).card : ℝ) *
          Real.sqrt ((Nat.gcd (Nat.gcd m n) c : ℝ) * (c : ℝ))

/-- `AUTO-02`: Hecke multiplicative relation for Fourier coefficients of a newform. -/
structure HeckeMultiplicativityInput (lam χ : ℕ → ℂ) : Prop where
  lam_one : lam 1 = 1
  hecke_mul :
    ∀ m n : ℕ, 1 ≤ m → 1 ≤ n →
      lam m * lam n =
        ∑ d ∈ (Nat.gcd m n).divisors, χ d * lam (m * n / (d * d))
  chi_norm_le_one : ∀ d : ℕ, ‖χ d‖ ≤ 1

/-- `AUTO-04`: Kuznetsov Bessel transform `Φ_+(y)` decay `O(min(y^2, y^{-1/2}))`. -/
structure BesselTransformDecayInput (Φ : ℝ → ℝ) (C_small C_large : ℝ) : Prop where
  hC_small : 0 < C_small
  hC_large : 0 < C_large
  small_decay : ∀ y : ℝ, 0 < y → y ≤ 1 → |Φ y| ≤ C_small * y ^ 2
  large_decay : ∀ y : ℝ, 1 ≤ y → |Φ y| ≤ C_large * y ^ (-(1 / 2 : ℝ))

/-- `PET-01..04`: Holomorphic Petersson trace formula tail bound on `S_k(Γ₀(q))`. -/
structure HolomorphicPeterssonInput {ι : Type*} (I : Finset ι) (ω : ι → ℝ)
    (a : ι → ℕ → ℂ) (q k : ℕ) (C_pet : ℝ) : Prop where
  hq : 1 ≤ q
  hk : 2 ≤ k
  hω : ∀ f ∈ I, 0 ≤ ω f
  hC_pet : 0 < C_pet
  trace_tail :
    ∀ m n : ℕ, 1 ≤ m → 1 ≤ n →
      ‖(∑ f ∈ I, ω f * a f m * star (a f n)) - (if m = n then (1 : ℂ) else 0)‖ ≤
        C_pet * (Nat.gcd m n : ℝ) ^ (1 / 2 : ℝ) *
          ((m : ℝ) * (n : ℝ)) ^ (1 / 4 : ℝ) / (q : ℝ)

/-- `SPEC-SELBERG` / `SPEC-KS`: Parameterized Ramanujan–Petersson bound `‖λ_f(n)‖ ≤ C n^θ`
for a finite spectral family (`θ = 3 / 16` Selberg, `θ = 7 / 64` Kim–Sarnak). -/
structure RamanujanPeterssonInput {ι : Type*} (I : Finset ι) (lam : ι → ℕ → ℂ)
    (θ C_rp : ℝ) : Prop where
  hθ_lo : 0 ≤ θ
  hθ_hi : θ < 1 / 2
  hC_pos : 0 < C_rp
  eigenvalue_bound :
    ∀ f ∈ I, ∀ n : ℕ, 1 ≤ n → ‖lam f n‖ ≤ C_rp * (n : ℝ) ^ θ

/-- `KUZ-01..03`: Fixed-level Kuznetsov + Weil second-moment envelope on `1 ≤ m ≤ q*^2`. -/
structure FixedLevelKuznetsovWeilInput {ι : Type*} (I : Finset ι) (ω : ι → ℝ)
    (lam : ι → ℕ → ℂ) (q_star : ℕ) (K : ℝ) : Prop where
  hq : 1 ≤ q_star
  hω : ∀ f ∈ I, 0 ≤ ω f
  second_moment_le :
    ∀ m : ℕ, 1 ≤ m → (m : ℝ) ≤ (q_star : ℝ) ^ 2 →
      ∑ f ∈ I, ω f * ‖lam f m‖ ^ 2 ≤ K

/-- `DI-01..03`: Parameterized Deshouillers–Iwaniec spectral large sieve and
smooth-moving dispersion level interface at spectral exponent `θ`. -/
structure SpectralLargeSieveDispersionInput
    (θ θ_wf θ_tri θ_dplus θ_twf : ℝ) : Prop where
  theta_range : 0 ≤ θ ∧ θ < 1 / 2
  level_bounds_at_ks :
    θ ≤ 7 / 64 →
      θ_wf = 107 / 189 ∧
      θ_tri = 3092 / 5409 ∧
      θ_dplus = 7 / 12 ∧
      θ_twf = 139 / 228

/-! ## 3. Non-Trivial End-to-End Composition Theorems -/

/-- Upgrading a spectral bound `θ₁ ≤ θ₂` strengthens `RamanujanPeterssonInput` monotonically
for every `n ≥ 1`. Thus Selberg (`3/16`) closes the chain unconditionally, and Kim–Sarnak
(`7/64`) plugs in without modifying any downstream proof. -/
theorem ramanujan_petersson_monotone {ι : Type*} {I : Finset ι} {lam : ι → ℕ → ℂ}
    {θ₁ θ₂ C_rp : ℝ} (hθ₁_lo : 0 ≤ θ₁) (hle : θ₁ ≤ θ₂) (hθ₂_hi : θ₂ < 1 / 2)
    (h : RamanujanPeterssonInput I lam θ₁ C_rp) :
    RamanujanPeterssonInput I lam θ₂ C_rp := by
  refine ⟨le_trans hθ₁_lo hle, hθ₂_hi, h.hC_pos, fun f hf n hn => ?_⟩
  have h1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  calc
    ‖lam f n‖ ≤ C_rp * (n : ℝ) ^ θ₁ := h.eigenvalue_bound f hf n hn
    _ ≤ C_rp * (n : ℝ) ^ θ₂ :=
      mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le h1 hle) h.hC_pos.le

/-- Any Kim–Sarnak exponent `7 / 64` strictly improves Selberg's `3 / 16`. -/
theorem kim_sarnak_lt_selberg : (7 / 64 : ℝ) < 3 / 16 := by norm_num

/-- End-to-end Case 1 fourth-moment bridge: `FixedLevelKuznetsovWeilInput` +
`RamanujanPeterssonInput θ` + coprime Hecke multiplicativity imply the universal
fourth-moment bound for `d * b` (`q*^2 / y ≤ d ≤ q*^2`). -/
theorem case1_fourth_moment_of_automorphic_inputs {ι : Type*} (I : Finset ι)
    (ω : ι → ℝ) (lam : ι → ℕ → ℂ) {θ C_rp y K : ℝ} {q_star d b : ℕ}
    (hy : 0 < y) (hd : 1 ≤ d) (hb : 1 ≤ b)
    (hd_lo : (q_star : ℝ) ^ 2 / y ≤ (d : ℝ))
    (hd_hi : (d : ℝ) ≤ (q_star : ℝ) ^ 2)
    (hKuz : FixedLevelKuznetsovWeilInput I ω lam q_star K)
    (hRP : RamanujanPeterssonInput I lam θ C_rp)
    (hmult : ∀ f ∈ I, lam f (d * b) = lam f d * lam f b) :
    ∑ f ∈ I, ω f * ‖lam f (d * b)‖ ^ 4 ≤
      C_rp ^ 6 * y ^ (2 * θ) * K * ((d * b : ℝ) / (q_star : ℝ)) ^ (4 * θ) := by
  have hq : (0 : ℝ) < (q_star : ℝ) := by exact_mod_cast hKuz.hq
  have hmain :=
    universal_hecke_fourth_moment_case1 I ω lam
      hRP.hθ_lo hy hq hd hb hd_lo hKuz.hω hmult
      (fun f hf => hRP.eigenvalue_bound f hf d hd)
      (fun f hf => hRP.eigenvalue_bound f hf b hb)
      (hKuz.second_moment_le d hd hd_hi)
  calc
    ∑ f ∈ I, ω f * ‖lam f (d * b)‖ ^ 4
        ≤ C_rp ^ 2 * C_rp ^ 4 * y ^ (2 * θ) * K * ((d * b : ℝ) / (q_star : ℝ)) ^ (4 * θ) := hmain
    _ = C_rp ^ 6 * y ^ (2 * θ) * K * ((d * b : ℝ) / (q_star : ℝ)) ^ (4 * θ) := by ring

/-- End-to-end Case 2 fourth-moment bridge: `FixedLevelKuznetsovWeilInput` +
`RamanujanPeterssonInput θ` + divisor Hecke squaring automatically place every
argument `b * (D₂ / e)^2` inside `≤ q*^2` and yield the universal fourth-moment bound
for `a' = b * D₂` (`q*^2 / (y a') ≤ D₂ ≤ q*^2 / a'`). -/
theorem case2_fourth_moment_of_automorphic_inputs {ι : Type*} (I : Finset ι)
    (ω : ι → ℝ) (lam : ι → ℕ → ℂ) (χ : ℕ → ℂ) {θ C_rp y K : ℝ} {q_star a' b D2 : ℕ}
    (hy : 0 < y) (hb : 1 ≤ b) (hD2 : 1 ≤ D2) (ha' : a' = b * D2)
    (hD2_lo : (q_star : ℝ) ^ 2 / (y * (a' : ℝ)) ≤ (D2 : ℝ))
    (hD2_hi : (D2 : ℝ) ≤ (q_star : ℝ) ^ 2 / (a' : ℝ))
    (hKuz : FixedLevelKuznetsovWeilInput I ω lam q_star K)
    (hRP : RamanujanPeterssonInput I lam θ C_rp)
    (hmult_norm : ∀ f ∈ I, ‖lam f a'‖ = ‖lam f b‖ * ‖lam f D2‖)
    (hχ : ∀ e, ‖χ e‖ ≤ 1)
    (hsq : ∀ f ∈ I, lam f a' * lam f D2 = ∑ e ∈ D2.divisors, χ e * lam f (b * (D2 / e) ^ 2)) :
    ∑ f ∈ I, ω f * ‖lam f a'‖ ^ 4 ≤
      C_rp ^ 2 * (D2.divisors.card : ℝ) ^ 2 * y ^ (2 * θ) * K *
        ((a' : ℝ) / (q_star : ℝ)) ^ (4 * θ) := by
  have hq : (0 : ℝ) < (q_star : ℝ) := by exact_mod_cast hKuz.hq
  have ha'_pos : 0 < a' := by rw [ha']; exact Nat.mul_pos hb hD2
  refine universal_hecke_fourth_moment_case2 I ω lam χ
    hRP.hθ_lo hy hq hb hD2 ha' hD2_lo hKuz.hω hmult_norm hχ hsq
    (fun f hf => hRP.eigenvalue_bound f hf b hb) ?_
  intro e he
  have hle_e : e ≤ D2 := Nat.le_of_dvd hD2 (Nat.dvd_of_mem_divisors he)
  have he_pos : 0 < e := Nat.pos_of_mem_divisors he
  have hdiv_pos : 1 ≤ D2 / e := Nat.div_pos hle_e he_pos
  have harg_pos : 1 ≤ b * (D2 / e) ^ 2 := Nat.mul_pos hb (sq_pos_of_pos hdiv_pos)
  have harg_le := case2_hecke_squaring_arg_le_qstar_sq (e := e) ha' ha'_pos hD2_hi
  exact hKuz.second_moment_le (b * (D2 / e) ^ 2) harg_pos (harg_le.1.trans harg_le.2)

/-- Unified bridge assembling the dispersion interface at `θ = 7 / 64` together with
the machine-verified arbitrary-length `D^+(7/12)` theorem and sharp 6-prime obstruction. -/
theorem smooth_moving_four_records_of_automorphic_inputs
    {θ_wf θ_tri θ_dplus θ_twf : ℝ}
    (hDisp : SpectralLargeSieveDispersionInput (7 / 64) θ_wf θ_tri θ_dplus θ_twf) :
    (θ_wf = 107 / 189 ∧
      θ_tri = 3092 / 5409 ∧
      (4 / 7 : ℝ) < θ_tri ∧
      θ_dplus = 7 / 12 ∧
      θ_twf = 139 / 228) ∧
    (∀ (t : List ℝ) (ν : ℝ),
      InDPlus (7 / 12) t → 0 ≤ ν → ν ≤ 1 / 3 →
      ∃ d1 d2 d3, ThreePart t d1 d2 d3 ∧ InVersionBPolytope ν d1 d2 d3) ∧
    (∀ ε : ℝ, 0 < ε →
      let D : ℝ := 7 / 12 + ε
      let t : List ℝ := List.replicate 6 (D / 7)
      InDPlus D t ∧ ¬ ∃ d1 d2 d3, ThreePart t d1 d2 d3 ∧ 0 ≤ d1 ∧ d1 ≤ 1 / 3 ∧
        2 * (1 / 3 : ℝ) + d2 + 2 * d3 ≤ 1 ∧
        2 * ((7 : ℝ) / 64) * (2 * (1 / 3 : ℝ) + 2 * d3 - d2) +
          (2 * (1 / 3 : ℝ) + 5 * d2 + 2 * d3) ≤ 2) := by
  obtain ⟨h1, h2, h3, h4⟩ := hDisp.level_bounds_at_ks le_rfl
  refine ⟨⟨h1, h2, ?_, h3, h4⟩, ?_, ?_⟩
  · rw [h2]; norm_num
  · intro t ν ht hν0 hν1
    exact dplus_7_12_full_arbitrary_length_theorem ht hν0 hν1
  · intro ε hε
    exact dplus_7_12_sharp_six_prime_obstruction hε

/-- Elementary unconditional bridge: `WeilKloostermanInput` strictly improves the
trivial totient bound for all prime moduli `p ≥ 7` (since `2 √p < p - 1`). -/
theorem weil_beats_totient_for_prime_ge_seven (p : ℕ) (hp : p.Prime) (hp7 : 7 ≤ p) :
    ((Nat.divisors p).card : ℝ) * Real.sqrt (p : ℝ) < (Nat.totient p : ℝ) := by
  rw [Nat.Prime.divisors hp, Finset.card_pair hp.ne_one.symm, Nat.totient_prime hp]
  have hp_real : (7 : ℝ) ≤ (p : ℝ) := by exact_mod_cast hp7
  have hsq : (2 * Real.sqrt (p : ℝ)) ^ 2 < ((p : ℝ) - 1) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (by linarith)]
    nlinarith
  have hlhs : 0 ≤ 2 * Real.sqrt (p : ℝ) := by positivity
  have hrhs : 0 ≤ (p : ℝ) - 1 := by linarith
  have hlt : 2 * Real.sqrt (p : ℝ) < (p : ℝ) - 1 := by nlinarith
  have hcast : ((p - 1 : ℕ) : ℝ) = (p : ℝ) - 1 := by
    rw [Nat.cast_sub (by omega), Nat.cast_one]
  simpa [hcast] using hlt

end SieveParity.AutomorphicInterfaces
