import Toolkit
import Lean.Util.CollectAxioms

set_option autoImplicit false
set_option relaxedAutoImplicit false
set_option Elab.async false

-- Headline Package-1 theorems (SieveParity)
#print axioms SieveParity.UniversalDivisorHeckeSquaring.universal_hecke_fourth_moment_case1
#print axioms SieveParity.UniversalDivisorHeckeSquaring.universal_hecke_fourth_moment_case2
#print axioms SieveParity.UniversalDivisorHeckeSquaring.general_nonsqfree_mobius_fourth_moment_case1
#print axioms SieveParity.UniversalDivisorHeckeSquaring.oldform_fourth_moment_contraction
#print axioms SieveParity.SmoothMovingHeckeShift.smooth_moving_2factor_107_189_glued
#print axioms SieveParity.SmoothMovingHeckeShift.smooth_moving_trilinear_3092_5409_beats_4_7
#print axioms SieveParity.SmoothMovingHeckeShift.smooth_moving_twf_139_228_q1
#print axioms SieveParity.DPlusSevenTwelfths.dplus_7_12_full_arbitrary_length_theorem
#print axioms SieveParity.DPlusSevenTwelfths.dplus_7_12_sharp_six_prime_obstruction
#print axioms SieveParity.ZeroZ0ChenWeightedLiouville.zero_z0_chen_weighted_pointwise_inequality
#print axioms SieveParity.ZeroZ0ChenWeightedLiouville.zero_z0_chen_weighted_goldbach_sum
#print axioms SieveParity.ZeroZ0ChenWeightedLiouville.nonneg_smooth_weight_theta_two_thirds_obstruction
#print axioms SieveParity.WeightedSieveDualsAndRoughChowla.weighted_sieve_4P1_inequality
#print axioms SieveParity.WeightedSieveDualsAndRoughChowla.weighted_sieve_6P1_sharp_dual
#print axioms SieveParity.AutomorphicInterfaces.kloostermanSum_comm
#print axioms SieveParity.AutomorphicInterfaces.kloostermanSum_norm_le_totient
#print axioms SieveParity.AutomorphicInterfaces.case1_fourth_moment_of_automorphic_inputs
#print axioms SieveParity.AutomorphicInterfaces.case2_fourth_moment_of_automorphic_inputs
#print axioms SieveParity.AutomorphicInterfaces.smooth_moving_four_records_of_automorphic_inputs
#print axioms SieveParity.AutomorphicInterfaces.weil_beats_totient_for_prime_ge_seven

-- Headline Package-2 theorems (ZArith)
#print axioms ZArith.prime_rough_reflected_chowla_of_grh
#print axioms ZArith.rough_rough_reflected_chowla_of_grh
#print axioms ZArith.signed_titchmarsh_of_inputs
#print axioms ZArith.narrow_window_shifted_primes_of_inputs
#print axioms ZArith.ford_multiplicity_parity_of_inputs
#print axioms ZArith.multilinear_reflected_chowla_of_inputs

/- Audit EVERY theorem in the entire local import closure (SieveParity + ZArith + GoldbachChowla*).
The standard-axiom allowlist [propext, Classical.choice, Quot.sound] is enforced programmatically. -/
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut names : Array Name := #[]
  for (name, info) in env.constants.toList do
    if let .thmInfo _ := info then
      if let some idx := env.getModuleIdxFor? name then
        let mod := env.header.moduleNames[idx]!.toString
        if mod.startsWith "SieveParity" || mod.startsWith "ZArith" || mod.startsWith "GoldbachChowla" then
          names := names.push name
  names := names.qsort Name.lt
  for name in names do
    let axioms ← collectAxioms name
    for a in axioms do
      unless #[``propext, ``Classical.choice, ``Quot.sound].contains a do
        throwError "TCB gate failed: {name} depends on {a}"
  logInfo m!"TCB PASS: {names.size} local theorem declarations across SieveParity + ZArith + GoldbachChowla; standard axioms only."
