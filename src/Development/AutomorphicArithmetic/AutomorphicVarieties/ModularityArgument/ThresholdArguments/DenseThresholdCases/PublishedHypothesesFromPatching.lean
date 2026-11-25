import Development.AutomorphicArithmetic.AutomorphicVarieties.AutomorphicForms.TemperedLocalComponents.DefQuatExists
import Development.AutomorphicArithmetic.AutomorphicVarieties.AutomorphicForms.TemperedLocalComponents.GelfandKazhdanReal
import Development.AutomorphicArithmetic.AutomorphicVarieties.AutomorphicForms.TemperedLocalComponents.NewformRepOf
import Development.AutomorphicArithmetic.AutomorphicVarieties.AutomorphicForms.TemperedLocalComponents.PCuspSS
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.BaseChangeUnits.CycFree
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ClozelCohomology.ClozelConjC
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.AfDesc
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.SVPatch
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.TPCohC
import Development.AutomorphicArithmetic.Foundations.Convolution.RealGroupAnalysis.QuadBC2
import Development.AutomorphicArithmetic.Foundations.Convolution.SplitEigenfunctions.AbsNormConj

namespace UpperTheory.V.HV.DescentVanishingReductions

open UpperTheory.V.Af UpperTheory.V.Published UpperTheory.V.Lit UpperTheory.V.Z.Bc

theorem published_hypotheses_from_patching_alt
    (hN : GlobalTheory.Mem.LiteralAutomorphy.LiteratureRankNHypothesis) (desc : Z.Desc.DescWeak) :
    HypothesesH' where
  litN := hN
  cohC := clozelCohC_alt hN
  conjC := Z.Coh.clozelConjC
  borelC := Z.Coh.borelInjC
  galR := Gal.SV.galois_rep_exists_totally_real_rank_two_of_base_change hN
    ConvolutionTheory.R2.quadBC2 admissibleReal
  smoR := strongMultOneReal
  gkR := gelfandKazhdanReal strongMultOneReal
  admR := admissibleReal
  bc := Br.quadBC0_of_two ConvolutionTheory.R2.quadBC2
  newform := newformRepOf cuspSemisimpleReal admissibleReal
  descU := desc
  cyc := cycC_holds
  cyc2 := Or.inl ConvolutionTheory.RankTwoDescent.descS
  quat := defQuatExists
  ssR := cuspSemisimpleReal

end UpperTheory.V.HV.DescentVanishingReductions
