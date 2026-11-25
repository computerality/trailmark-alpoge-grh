import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.DnEndsTop
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.KFinal
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.KatoTwoWOfPublishedH
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.LinkedUnlE
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.PublishedHypothesesFromPatching
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.Sp4In0

open UpperTheory.Top

namespace UpperTheory.V.HV.DescentVanishingReductions

theorem vwin_of_hypotheses_H_E_alt (hH : Af.HypothesesH') : VWin := by
  have bound := ZK.lemmaK_litN_alt hH.litN
  have ends := Z.Win.Dn.ends0_alt hH
  have unramified := Core0.automorphyUnramified_of_litN_of_gdEnd hH.litN ends.1
  have countI := Z.J.count_i_of_printed_bound_k_kato_automorphy hH bound
    (Z.Kato.WeilSphericalRecords.katoTwoW_of_printsH hH) unramified
  have countsIIandIII := countII_and_countIII_of_printsH_of_sp4In hH bound (sp4In0_alt hH)
  have countV := Z.J.count_v_of_printed_bound_k_reduced_unitary_lift hH bound ends.2
  exact Core.of_four_alt hH.litN bound countI countsIIandIII.1 countsIIandIII.2 countV

theorem v_window_of_automorphy_csd_ss_mono_odd
    (hN : GlobalTheory.Mem.LiteralAutomorphy.LiteratureRankNHypothesis) : VWin :=
  vwin_of_hypotheses_H_E_alt (published_hypotheses_from_patching_alt hN Z.Tf.SR.descWeak)

end UpperTheory.V.HV.DescentVanishingReductions

theorem UpperTheory.V.v_window_of_literal_automorphy_n
    (hN : GlobalTheory.Mem.LiteralAutomorphy.LiteratureRankNHypothesis) : VWin :=
  HV.DescentVanishingReductions.v_window_of_automorphy_csd_ss_mono_odd hN
