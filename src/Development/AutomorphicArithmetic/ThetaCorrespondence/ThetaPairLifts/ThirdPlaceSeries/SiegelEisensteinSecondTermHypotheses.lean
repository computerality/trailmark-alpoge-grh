import Development.AbelianVarietyTheory.Proofs.IwasawaDecomposition.RowRatWOfRowTest
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.LocalTypeDictionary.EvaluationGridOfJoin
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.LocalTypeDictionary.FunctionalsSeparateOfHoweUnramOfSiegelWeil
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.LocalTypeDictionary.TestVectorAtDatumOfJoin
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.FourierCoefficientFitOfJoin
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.HypothesesNonemptyOfUnramifiedExponents
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.LinkedBundlesL3OfOpen
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.RowFunAtGridA
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.TopPlug

namespace UpperTheory.Lit

open GlobalTheory GlobalTheory.Fc GlobalTheory.Mem GlobalTheory.Mem.Top GlobalTheory.Mem.Top.Bl
open GlobalTheory.Mem.LiteralAutomorphy GlobalTheory.IndefiniteRowSideFullHecke.WeilTensorModels
open UpperTheory.Top

theorem nonempty_hyps_definite_side_of_closed_bound
    (P : S0.UnitaryGroupThirdPlaceHypotheses) (F : FunPr.ThetaLocalInputs)
    (hA : ThetaIntegralsAgree) (hM : LocalMatching) (hX : CovTop.CovolumeBoundOfX)
    (hL : UpperTheory.Zero.LLC.RecTExists)
    (hN : ∀ c : ℝ, RL.LinkedAt (parametersOfDependence hL c) (fun Q L =>
      R1.SlotNormCondition Q L fun 𝒞 => Formalism.MainNotions.Closed 𝒞 fun Fm _ =>
        NLink.BoundAtTwoThreeFamilyFonAlt Fm)) :
    Nonempty (HypsAlt S0.NL DefiniteSideCondition) := by
  have localData := P.litN
  have separate := functionalsSeparate_of_howeUnram_of_siegelWeil F Hk3.howeUnram_holds
    P.siegelWeilUnitaryConvergent
  have rationalRow : S0.RowRat := rowRatW_of_rowTest (T.test_vector_assembly_holds
    F.siegelSetUnitary F.howeDualityReal P.greenCuspidal F localData.join localData.fe hA hM separate)
  have fit := BigTop.Fun.Close.fourier_coefficient_fit_of_join_alt F localData.join localData.fe
    hA hM separate (S0.ontoX_and_lamLow_of_unitaryGroupHypotheses' P).2
  obtain ⟨evalCutoff, evaluation⟩ := evaluation_grid_of_join F.howeDualityReal hM F
    localData.join localData.fe hA (WeilConv.twisted_weil_representation_convergence F.siegelSetUnitary F)
    (T.twisted_local_factors_match F.howeDualityReal F hA hM) (T.twisted_square_theta_integrals_eq F hA hM) separate
  obtain ⟨rowCutoff, functionalRow⟩ := StageOne.rowFun_at_gridA_alt P.discreteSeriesCover
    P.harishChandraModules P.cuspRapidDecay P.casselmanWallach P.rayClassFieldSt fit

  -- Both estimates apply on the same grid above the larger cutoff.
  let cutoff := max rowCutoff evalCutoff
  let origin := HeightCounting.Up.extensionWithOrigin hL cutoff
  let gridExtension := extensionWithAtProperty hL origin (GridA cutoff)
  have onGrid : EvLgG (GridA cutoff) := evaluation cutoff (le_max_right _ _)
  have openParams := (Glob.open_and_linked_of_stronger_extension_alt hL
    (HeightCounting.Up.extensionWithList hL cutoff) gridExtension SExt.none (geoCl anyGeometry)
    (fun _ _ _ _ _ _ _ _ _ _ _ _ _ row => ⟨row.1.1⟩)).2 (T.open0_of_unitary_group_hypotheses P hL cutoff)
  have functional := functionalRow cutoff (le_max_left _ _) hL origin SExt.none (geoCl anyGeometry)
    (fun _ _ _ _ _ _ _ _ _ _ _ _ _ row => ⟨row.1⟩) openParams
  have linked := Glob.CovolRow.linked_bundles_l3_of_open_alt P.discreteSeriesCover
    P.harishChandraModules P.cuspRapidDecay P.casselmanWallach P.rayClassFieldSt hX hL
    gridExtension SExt.none (geoCl anyGeometry) (fun _ _ _ _ _ _ _ _ _ _ _ _ _ row => ⟨row.1.1.1⟩) openParams
  exact S0.StageU.hypotheses_nonempty_of_unramified_exponents_alt P rationalRow hL cutoff
    (GridA cutoff) onGrid (hN cutoff) functional linked

theorem every_character_of_theta_integrals_local_matching (P : S0.UnitaryGroupThirdPlaceHypotheses)
    (F : FunPr.ThetaLocalInputs) (hA : ThetaIntegralsAgree) (hM : LocalMatching)
    (hX : CovTop.CovolumeBoundOfX) (hL : UpperTheory.Zero.LLC.RecTExists) (hV : VWin) :
    UpperTheory.EveryCharacter :=
  every_character_of_green_v_win (GreenBridge.green_of_regular P.greenRegularCharacters) hV
    (nonempty_hyps_definite_side_of_closed_bound P F hA hM hX hL fun c =>
      UpperTheory.N.boundAtTwoThree_linked_of_recT P.nLink (parametersOfDependence hL c))

end UpperTheory.Lit
