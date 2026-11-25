import GroundTheory.HeightsAndTheta.Heights.ElementarySymmetric.PLiftGraphFactorX
import GroundTheory.HeightsAndTheta.Heights.KleimanAmpleness.ExistsAmpleBaseLocalizationEq
import GroundTheory.HeightsAndTheta.Heights.KleimanAmpleness.TwistMulTwistTwistSys
import GroundTheory.HeightsAndTheta.Heights.LocalFiniteness.BranchInverseOffHypersurfaceHolds

namespace GroundTheory.Heights₂.Heights.AutoClose

open Kleiman.SectionsOverLocalization

theorem Targets_LiftGraphMetric : Targets.LiftGraphMetric.Statement :=
  Targets.LiftGraphMetric.proof Targets.LiftGraphFactor.closed

theorem model_very_ample_equality_holds : ModelVeryAmpleEq.Statement :=
  ModelVeryAmpleEq.proof VeryAmpleEq.full model_mul_sections_holds model_change_very_ample_holds

theorem very_ample_model_holds : VeryAmpleModel.Statement :=
  VeryAmpleModel.proof VeryAmpleEq.full model_change_generated_holds

end GroundTheory.Heights₂.Heights.AutoClose
