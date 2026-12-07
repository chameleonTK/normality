import Normality
import Lean

#print axioms Normality.gaussBranch_mem_Icc
#print axioms Normality.gaussBranch_geometry
#print axioms Normality.ae_continuedFractionCount_of_ergodic
#print axioms Normality.exists_absolutelyNormal_and_continuedFractionNormal_of_gaussErgodic
#print axioms Normality.ergodic_gaussMap
#print axioms Normality.exists_absolutelyNormal_and_continuedFractionNormal
#print axioms FractalGeometry.Ergodic.birkhoffSum_le_birkhoffMax
#print axioms FractalGeometry.Ergodic.birkhoffMax_nonneg
#print axioms FractalGeometry.Ergodic.exists_birkhoffMax_eq
#print axioms FractalGeometry.Ergodic.birkhoffMax_mono
#print axioms FractalGeometry.Ergodic.birkhoffMax_le_add
#print axioms FractalGeometry.Ergodic.exists_birkhoffSum_pos_iff
#print axioms FractalGeometry.Ergodic.preimage_birkhoffUnbounded
#print axioms FractalGeometry.Ergodic.birkhoffUnbounded_subset
#print axioms FractalGeometry.Ergodic.birkhoffSum_sub_of_comp_eq
#print axioms FractalGeometry.Ergodic.tendsto_inv_mul_of_forall_exists_le
#print axioms FractalGeometry.Ergodic.measurable_birkhoffSum
#print axioms FractalGeometry.Ergodic.integrable_birkhoffSum
#print axioms FractalGeometry.Ergodic.measurable_birkhoffMax
#print axioms FractalGeometry.Ergodic.integrable_birkhoffMax
#print axioms FractalGeometry.Ergodic.measurableSet_birkhoffUnbounded
#print axioms FractalGeometry.Ergodic.setIntegral_birkhoffMax_pos_nonneg
#print axioms FractalGeometry.Ergodic.maximal_ergodic_of_measurable
#print axioms FractalGeometry.Ergodic.maximal_ergodic
#print axioms FractalGeometry.Ergodic.setIntegral_birkhoffUnbounded_nonneg
#print axioms FractalGeometry.Ergodic.measure_birkhoffUnbounded_eq_zero
#print axioms FractalGeometry.Ergodic.birkhoff_ae_of_measurable
#print axioms FractalGeometry.Ergodic.birkhoff_ae
#print axioms FractalGeometry.Ergodic.birkhoff_ergodic

-- Check the entire imported module, including its private declarations.
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut count : Nat := 0
  for (decl, _) in env.constants.toList do
    let some idx := env.getModuleIdxFor? decl | continue
    let some mod := env.header.moduleNames[idx.toNat]? | continue
    unless mod == `Normality.External.Birkhoff || mod == `Normality.GaussBranchGeometry ||
        mod == `Normality.GaussErgodicCriterion || mod == `Normality.GaussErgodicity do continue
    count := count + 1
    for ax in ← collectAxioms decl do
      unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
        throwError "unexpected axiom {ax} in {decl}"
  if count == 0 then throwError "missing T25 declarations"
  logInfo m!"Audited transitive axioms for {count} declarations in the four T25 modules"
