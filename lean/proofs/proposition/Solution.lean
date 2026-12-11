-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Arith.PolynomialValues.GyC51Settlement

open D5.S3.Arith.PolynomialValues.GyC51Settlement
open D5.S0.Certificates.GiacomelliLogConcaveConeNonconvex (logConcaveOp)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  -- The evaluator takes the prefix function before it is applied to an index.
  have inputPrefix_eq (x : ℕ → Polynomial ℝ) (m : ℕ) :
      GyC51Target.inputPrefix x m = inputPrefix x m := rfl
  have coeffLogConcave_iff (f : Polynomial ℝ) :
      GyC51Target.CoeffLogConcave f ↔ CoeffLogConcave f := by
    simp only [GyC51Target.CoeffLogConcave, CoeffLogConcave, logConcaveOp, pow_two, mul_comm]
  simpa only [wishpool_target_prop, claim,
    GyC51Target.StronglyQLogConcave, StronglyQLogConcave, GyC51Target.qLe, qLe,
    GyC51Target.E, E, GyC51Target.H, H, GyC51Target.e, e, GyC51Target.h, h,
    inputPrefix_eq, coeffLogConcave_iff] using result
