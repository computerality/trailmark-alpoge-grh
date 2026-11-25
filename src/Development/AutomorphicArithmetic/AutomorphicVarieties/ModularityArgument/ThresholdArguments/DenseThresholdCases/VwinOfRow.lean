import Development.AbelianVarietyTheory.Proofs.DivisorProofs.AbelianDualCrystalOfHyp
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.CrystallineSmoothLiftOfRelations
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.ImportsSideExtra
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.PeriodComparisonHolds
import Development.AutomorphicArithmetic.AutomorphicVarieties.ModularityArgument.ThresholdArguments.DenseThresholdCases.WindowBoundOfLiteratureLevel
import Development.AutomorphicArithmetic.Foundations.LocalLanglands.LocalCentralUnits.RecTExists
import Development.AutomorphicArithmetic.ThetaCorrespondence.GoodReduction.SerreTate
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.EveryCharacterOfLiteratureOfVWin

namespace UpperTheory.LiteratureTheorems

open GlobalTheory.Mem.LiteralAutomorphy

private theorem literature_cm (O : OpenLiteratureStatements) : LiteratureCMHypothesis where
  gm := grothendieck_deformation_of_literature O
  dr := PositivityTheory.DualRT.abelianDeRham
  dual := GlobalTheory.abelianDualCrystal_of_dual_of_smoothLift GlobalTheory.dualAbelianScheme
    GlobalTheory.SmoothLift.crystallineSmoothLift_of_relations
  per := GlobalTheory.PeriodFamily.periodComparison_holds
  gmp := GlobalTheory.GaussManinTop.main
  st := UpperTheory.Lit.serreTateGoodReduction
  cm := PositivityTheory.Prw.ellipticMainTheoremCM_holds
  hj := GlobalTheory.Laid.hcfj_holds
  dri := siegel_klingen_deligne_ribet_of_literature O
  pz := PositivityTheory.Prw.partialZetaFunctionalEquation_holds
  fe := GlobalTheory.Top.heckeTateFE

/-- The window uses the same local, automorphic and cohomological inputs as the theta lift. -/
theorem literature_window (O : OpenLiteratureStatements) : UpperTheory.Top.VWin :=
  UpperTheory.V.v_window_of_literal_automorphy_n {
    loc := { literature_local O with }
    aut := { literature_automorphy O with
      bc := UpperTheory.BaseChangeIdentities.baseChangeN
      gal := O.localGlobalRow }
    coh := literature_cohomology O
    cm := literature_cm O }

end UpperTheory.LiteratureTheorems

theorem UpperTheory.One.vwin_of_row (h : UpperTheory.GalStar.Row0b fun h rc => UpperTheory.Zero.LLC.IsRecT h rc) :
    UpperTheory.Top.VWin :=
  UpperTheory.LiteratureTheorems.literature_window ⟨h, UpperTheory.Zero.LLC.recTExists⟩
