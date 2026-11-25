import CompanionTheory.RealGroups.DiscreteSeries.DiscreteSeriesClassification.DiscreteSeriesExhaustion.DsExhaust
import CompanionTheory.RealGroups.UnitaryAdmissibility.ArchimedeanUnitaryDual.FinalB
import CompanionTheory.SpectralGeometry.LocalGlobalProofs.AdelicAnalysis.Imports
import Development.AbelianVarietyTheory.Proofs.AbelianSchemeLawProofs.PrincipalPolarisationUniqueSection
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.AbelianSchemeHomLiftingNilpotentDividedPowers
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.ArithHilbertSamuelOfPrincipalisation
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.CmCurveGoodOutsidePrime
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.CuspidalMirabolicHolds
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.DixmierMalliavinFactorisationFromLibrary
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.ExistsMulEquiv
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.GoodChernWeil
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.GrothendieckDeformationOfLifting
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.HeckeTateFE
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.HolomorphicDiscreteSeriesHolds
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.HoweDualityRealHolds
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.ImportsTailTer
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.InfinitesimalEquivalenceUnitaryGroupPQ
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.JoinOutOfFive
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.KFiniteVectorsIrreducibleUnitaryUnitaryGroupPQ
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.KawamataViehwegOfNadelVanishingPair
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.KudlaSplittingSplitUnitary
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.L2ExtensionLogCanonical
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.LoceulerHolds
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.LocfinHolds
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.LogDerOneHolds
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.MetaplecticRepresentationHolds
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.SemiAbelianLieSeminegativeBis
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.SiegelToroidalIntegralHolds
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.ToroidalCompactificationHolds
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.VolGeOfHilbertSamuel
import Development.AbelianVarietyTheory.Proofs.InertiaEigenvalues.BhattScholzeIntegral
import Development.AbelianVarietyTheory.Proofs.InertiaEigenvalues.DeRhamPotentiallySemistable
import Development.AbelianVarietyTheory.Proofs.InertiaEigenvalues.FixedNeBotOfIsSubquotient
import Development.AbelianVarietyTheory.Proofs.InertiaEigenvalues.HeckeLAdicCharacterAboveOfPublished
import Development.AbelianVarietyTheory.Proofs.InertiaEigenvalues.UnramifiedOrthogonalityHolds
import Development.AbelianVarietyTheory.Proofs.SatakeParameters.ExistsCount
import Development.AutomorphicArithmetic.AutomorphicVarieties.AutomorphicForms.TemperedLocalComponents.PSpecC
import Development.AutomorphicArithmetic.Foundations.BaseChangeIdentities.DefiniteNHolds
import Development.AutomorphicArithmetic.ThetaCorrespondence.AlgebraicCharacters.AlgebraicCharacterWD
import Development.AutomorphicArithmetic.ThetaCorrespondence.FockModels.GlnTemp
import Development.AutomorphicArithmetic.ThetaCorrespondence.FockModels.RallisDM
import Development.AutomorphicArithmetic.ThetaCorrespondence.GaloisRepresentations.BlochKatoLocal
import Development.AutomorphicArithmetic.ThetaCorrespondence.GaloisRepresentations.GreenbergWiles
import Development.AutomorphicArithmetic.ThetaCorrespondence.GaloisRepresentations.HeckeDeRham
import Development.AutomorphicArithmetic.ThetaCorrespondence.Linnik
import Development.AutomorphicArithmetic.ThetaCorrespondence.PrismaticDieudonne.PrismaticDieudonneHodge
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.LitCharCrys
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.SiegelEisensteinSecondTermHypotheses
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.TopCovolSlim2Use
import Development.AutomorphicArithmetic.ThetaCorrespondence.WeilRepresentation.WeilEx
import Development.AutomorphicSpectrum.Proofs.GlobalProofs.AdmissibleOfIwasawaDecomposition
import Development.DiscreteGroups.GlobalIrreducibility.LConvFinal
import Development.WeilBound.CoreStatements.AbelianHeightsDuality.PublishedTheoremStatements.BridgesAut
import Development.WeilBound.CoreStatements.AbelianHeightsDuality.PublishedTheoremStatements.BridgesGeo
import Development.WeilBound.CoreStatements.AbelianHeightsDuality.PublishedTheoremStatements.BridgesRep
import Development.WeilBound.CoreStatements.AutomorphicKernels.DeligneRibet.DeligneRibetHolds
import Development.WeilBound.CoreStatements.AutomorphicKernels.DualAbelianScheme.AbelianDeRhamDuality.AbelianDeRhamDuality
import Development.WeilBound.CoreStatements.AutomorphicKernels.MoriwakiBigness.MoriwakiBigTheorem.Outright
import Development.WeilBound.CoreStatements.AutomorphicKernels.NadelVanishing.TopNSI
import Development.WeilBound.CoreStatements.AutomorphicKernels.SiegelWeilFormula.SiegelWeilStandard.SiegelWeilStd
import Development.WeilBound.CoreStatements.HodgeTatePoints.ZarTop
import Development.WeilBound.CoreStatements.PublishedTheorems.CasselmanWallach.FinalB
import Development.WeilBound.CoreStatements.PublishedTheorems.ClozelPurity.Bridge
import Development.WeilBound.CoreStatements.PublishedTheorems.GlobalEulerCharacteristic.GlobalEulerCharOfLemmaX
import Development.WeilBound.CoreStatements.PublishedTheorems.GlobalFiniteness.GlobalFiniteness
import Development.WeilBound.CoreStatements.PublishedTheorems.PoitouTateDuality.PoitouTateNineTerm.PoitouTateNormalisedHolds
import Development.WeilBound.CoreStatements.PublishedTheorems.SmoothVectorEstimates.CuspidalMultiplicityOne
import Development.WeilBound.CoreStatements.ResolutionCharZero.PrincipalisationCharZeroClosed
import Development.WeilBound.CoreStatements.ResolutionCharZero.ResolutionCharZero
import Development.WeilBound.CoreStatements.StandardPublishedResults.StandardTheoremStatements.CuspDecaySobolev
import Development.WeilBound.CoreStatements.StandardPublishedResults.StandardTheoremStatements.HarishChandraModules
import Development.WeilBound.CoreStatements.StandardPublishedResults.StandardTheoremStatements.HeckeLEntireAndNonzeroAtOne
import Development.WeilBound.CoreStatements.StandardPublishedResults.StandardTheoremStatements.HermitianHassePrinciple
import Development.WeilBound.CoreStatements.StandardPublishedResults.StandardTheoremStatements.RealMetaplecticRepresentation
import Development.WeilBound.CoreStatements.StandardPublishedResults.StandardTheoremStatements.SchurOrthogonalitySquareIntegrable
import Development.WeilBound.CoreStatements.TemperedRepresentationTheory.ArakelovCycleHeights.CycleHeightFormulas.CycleHeightsDirect
import Development.WeilBound.CoreStatements.TemperedRepresentationTheory.ChernDegreeComplex.ChernDegreeComplex
import Development.WeilBound.CoreStatements.TemperedRepresentationTheory.FormalAlgebraisation.Development
import Development.WeilBound.CoreStatements.TemperedRepresentationTheory.MultiplicityOneRigidity.GelfandKazhdanDualOfRigidity
import Development.WeilBound.CoreStatements.TemperedRepresentationTheory.NefDivisors.NefRR
import Development.WeilBound.CoreStatements.TemperedRepresentationTheory.PoincareLelong.PoincareLelongInv
import Development.WeilBound.CoreStatements.TotallyDisjointProducts.SLGLProductIrreducibility.TdpFill
import Development.WeilBound.RepresentationTheoryGL.CasimirAlgebra.KugaCoordinates.ClozelCohomological
import Development.WeilBound.RepresentationTheoryGL.ConstantTermFiniteness.CuspidalConstantTerms.FiniteOfCuspOfConstTerm
import Development.WeilBound.RepresentationTheoryGL.DiscreteSeries.DiscreteSeriesCovers.FdTopB
import Development.WeilBound.RepresentationTheoryGL.EisensteinSeries.SiegelEisensteinContinuation.EisensteinChartSplitting.SiegelEisensteinContinuation
import Development.WeilBound.RepresentationTheoryGL.UnitaryDualProof.BernsteinExponentBounds.BernAll
import Development.WeilBound.ThetaLifts.Reductions.FiniteClosure.TheoremKOfMod

set_option synthInstance.maxHeartbeats 200000

namespace UpperTheory.LiteratureTheorems

set_option genInjectivity false in
set_option genSizeOfSpec false in
structure OpenLiteratureStatements : Prop where
  localGlobalRow : _root_.UpperTheory.One.M.Row
  localLanglandsExists : _root_.UpperTheory.Zero.LLC.RecTExists

theorem siegel_klingen_deligne_ribet_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.SiegelKlingenDeligneRibet :=
  PositivityTheory.Prw.siegelKlingenDeligneRibet_of PositivityTheory.Prw.siegelKlingen_holds PositivityTheory.PfDR.deligneRibet_holds

theorem join_out_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Mem.LiteralAutomorphy.JoinOut :=
  GlobalTheory.JoinFun.joinOut_of_five PositivityTheory.Prw.ellipticMainTheoremCM_holds GlobalTheory.Laid.hcfj_holds (siegel_klingen_deligne_ribet_of_literature O) PositivityTheory.Prw.partialZetaFunctionalEquation_holds GlobalTheory.Top.heckeTateFE

theorem algebraic_character_wd_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.AlgebraicCharacterWD :=
  UpperTheory.Lit.CharWD.algebraicCharacterWD GlobalTheory.globalArtinReciprocity_holds UpperTheory.Lit.heckeLAdicCharacterDeRham GlobalTheory.deRham_potentiallySemistable

theorem ar_calc_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.ArCalc :=
  GlobalTheory.ArithmeticHeightTower.ArakelovDirectHeights.arCalc_direct PositivityTheory.Tls2.Pl.poincareLelong PositivityTheory.ResPlug.FromRes.resK

theorem ar_degree_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.ArDegree :=
  PositivityTheory.Prw.arDegree_of (GlobalTheory.Published.CycleHeights.heightProjection (GlobalTheory.ArithmeticHeightTower.ArakelovDirectHeights.cycleHeights_direct PositivityTheory.Tls2.Pl.poincareLelong PositivityTheory.ResPlug.FromRes.resK)) PositivityTheory.Tls2.Chern2.chernDegreeComplex

theorem arith_hilbert_samuel_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.ArithHilbertSamuel :=
  GlobalTheory.arithHilbertSamuel_of_principalisation PositivityTheory.ResPlug.WeightsCompactStabilizer.principalisation_closed

theorem base_change_definite_unitary_group_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.BaseChangeDefiniteUnitaryGroup :=
  UpperTheory.BaseChangeIdentities.definiteN_of UpperTheory.BaseChangeIdentities.baseChangeN

theorem bhatt_scholze_crystalline_lattices_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.BhattScholzeCrystallineLattices :=
  (GlobalTheory.bhattScholze_coeff GlobalTheory.BSP.bhattScholzeIntegral)

theorem ess_square_integrable_segments_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.EssSquareIntegrableSegments :=
  PositivityTheory.Exh.essSquareIntegrableSegments_of_seg (PositivityTheory.RgGu.segmentRepresentation)

theorem pair_u_of_literature (O : OpenLiteratureStatements) : _root_.UpperTheory.GalS.PairUAlt :=
  _root_.UpperTheory.GalS.field_of_starFull_alt O.localLanglandsExists DiscreteGroups.sglob.LConv.localConverseGL (PositivityTheory.Exh.langlandsExhaustionGL_of_seg (PositivityTheory.RgGu.segmentRepresentation)) O.localGlobalRow

theorem gelfand_kazhdan_dual_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.GelfandKazhdanDual :=
  PositivityTheory.JMult1.gelfandKazhdanDual_of_rigidity PositivityTheory.AdelicQuotientData.jacquetShalikaRigidity UpperTheory.V.Af.cuspSpectrumGL.2.2

theorem generic_unlinked_gl_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.GenericUnlinkedGL :=
  GlobalTheory.RgGu.genericUnlinkedGL_of_segRep2 (PositivityTheory.RgGu.segmentRepresentation)

theorem grothendieck_ring_polynomial_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.GrothendieckRingPolynomial :=
  PositivityTheory.Groth.grothendieckRingPolynomial_of_seg (PositivityTheory.RgGu.segmentRepresentation)

theorem zelevinsky_polynomial_ring_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.ZelevinskyPolynomialRing :=
  PositivityTheory.Prw.zelevinskyPolynomialRing_of PositivityTheory.Prw.bernsteinZelevinskyFiniteness_holds PositivityTheory.RgGu.segmentRepresentation (grothendieck_ring_polynomial_of_literature O)

theorem depth_zero_induction_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.DepthZeroInduction :=
  (GlobalTheory.DepthZeroPass.depthZeroInduction GlobalTheory.CompanionTheory.GeoLink.geometricLemma PositivityTheory.Prw.bernsteinZelevinskyFiniteness_holds (zelevinsky_polynomial_ring_of_literature O))

theorem langlands_exhaustion_gl_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.LanglandsExhaustionGL :=
  PositivityTheory.Exh.langlandsExhaustionGL_of_seg (PositivityTheory.RgGu.segmentRepresentation)

theorem langlands_multisegments_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.LanglandsMultisegments :=
  PositivityTheory.Exh.langlandsMultisegments_of_seg (PositivityTheory.RgGu.segmentRepresentation)

theorem standard_cosocle_gl_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.StandardCosocleGL :=
  PositivityTheory.Exh.standardCosocleGL_of_seg (PositivityTheory.RgGu.segmentRepresentation)

theorem local_langlands_gl_recT_exists_of_literature (O : OpenLiteratureStatements) : _root_.UpperTheory.Zero.LLC.RecTExists :=
  _root_.UpperTheory.One.M.New.llOf_alt O.localLanglandsExists DiscreteGroups.sglob.LConv.localConverseGL (depth_zero_induction_of_literature O) GlobalTheory.BrauerZero.brauerDegreeZero GlobalTheory.Published.chevalleyUnits' GlobalTheory.globalArtinReciprocity_holds (langlands_exhaustion_gl_of_literature O) (langlands_multisegments_of_literature O) (standard_cosocle_gl_of_literature O) (zelevinsky_polynomial_ring_of_literature O) GlobalTheory.CompanionTheory.GeoLink.geometricLemma PositivityTheory.Prw.bernsteinZelevinskyFiniteness_holds

theorem tempered_product_of_square_integrable_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.TemperedProductOfSquareIntegrable :=
  UpperTheory.Lit.Cas.temperedProduct GlobalTheory.CompanionTheory.GeoLink.geometricLemma PositivityTheory.Prw.bernsteinZelevinskyFiniteness_holds PositivityTheory.Tls2.BZGL.irreducibleAdmissibleGL_top PositivityTheory.Tls2.BZGL.standardFunctorsFiniteLength_top (langlands_exhaustion_gl_of_literature O) (standard_cosocle_gl_of_literature O) (langlands_multisegments_of_literature O) (ess_square_integrable_segments_of_literature O)

theorem cusp_trace_class_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.CuspTraceClass :=
  PositivityTheory.Prw.cuspTraceClass_of PositivityTheory.Prw.dixmierMalliavinFactorisation_holds

theorem cycle_heights_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.CycleHeights :=
  GlobalTheory.ArithmeticHeightTower.ArakelovDirectHeights.cycleHeights_direct PositivityTheory.Tls2.Pl.poincareLelong PositivityTheory.ResPlug.FromRes.resK

theorem doubling_method (O : OpenLiteratureStatements) : GlobalTheory.Published.DoublingMethodLocalZetaIntegrals :=
  ResidueKilled.dm_of_two GlobalTheory.RapidDecay.cuspRapidDecay PositivityTheory.RgEis.Sp.Hd.siegelEisensteinContinuation trivial

theorem flath_factorisation_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.FlathFactorisation :=
  PositivityTheory.Prw.flathFactorisation_of CompanionTheory.Rg.Fl.B.flathTensorProduct CompanionTheory.Rg.Fl.B.unitaryIrreducibleAdmissible

theorem cusp_u_of_literature (O : OpenLiteratureStatements) : _root_.UpperTheory.GalS.CuspUAlt :=
  (_root_.UpperTheory.GalS.bridgeStar_alt (gelfand_kazhdan_dual_of_literature O)).2 (pair_u_of_literature O)

theorem green_series_st_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.GreenSeriesSt :=
  PositivityTheory.Prw.greenSeriesSt_of PositivityTheory.Stage1.PM.greenCuspidal

theorem grothendieck_deformation_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.GrothendieckDeformation :=
  GlobalTheory.Published.grothendieckDeformation_of_lifting PositivityTheory.DualRT.abelianDeRham GlobalTheory.abelianScheme_hom_lifting_nilpotent_dividedPowers

theorem grothendieck_messing_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.GrothendieckMessing :=
  GlobalTheory.Published.GrothendieckDeformation.grothendieckMessing (grothendieck_deformation_of_literature O)

theorem hecke_l_adic_character_crystalline_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.HeckeLAdicCharacterCrystalline :=
  _root_.UpperTheory.Lit.heckeLAdicCharacterCrystalline_of_deRham UpperTheory.Lit.heckeLAdicCharacterDeRham GlobalTheory.deRham_potentiallySemistable (algebraic_character_wd_of_literature O) (local_langlands_gl_recT_exists_of_literature O)

theorem hecke_l_adic_character_above_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.HeckeLAdicCharacterAbove :=
  GlobalTheory.HeckeAboveBridge.heckeLAdicCharacterAbove_of_potSemistable UpperTheory.Lit.heckeLAdicCharacterDeRham (hecke_l_adic_character_crystalline_of_literature O) GlobalTheory.deRham_potentiallySemistable

theorem hecke_l_adic_parameter_above_of_literature (O : OpenLiteratureStatements) : _root_.GlobalTheory.Published.HeckeLAdicParameterAboveAlt :=
  (_root_.GlobalTheory.heckeLAdicParameterAbove_of_algebraicCharacterWD_alt (algebraic_character_wd_of_literature O))

theorem kawamata_viehweg_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.KawamataViehweg :=
  GlobalTheory.KVFromPair.kawamataViehweg_of_nadelVanishingPair (GlobalTheory.nefNumerics_outright) (And.left (NadelVanishingSeparation.NSI.nadelVanishingAndNonKltDivisor))

theorem landherr_st_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.LandherrSt :=
  (GlobalTheory.QNorm.landherr_and_landherrSt).2

theorem carU_local_global_of_literature (O : OpenLiteratureStatements) : _root_.UpperTheory.GalS.CarUAlt :=
  (_root_.UpperTheory.GalS.ofDual_star_alt (PositivityTheory.PRW.GKD.gelfandKazhdanDual_of_multiplicityOne PositivityTheory.AdelicQuotientData.jacquetShalikaRigidity PositivityTheory.jumpWindows.cuspidalMultiplicityOne GlobalTheory.CompanionTheory.CuspFinGL.cuspFormsBoundedGL) O.localGlobalRow)

theorem carU_above_l_of_literature (O : OpenLiteratureStatements) : _root_.UpperTheory.GalS.CarUAlt :=
  (_root_.UpperTheory.GalS.carU_of_finite_gl_recT CuspFormAutomorphicBounds.automorphicFormsFiniteGL (local_langlands_gl_recT_exists_of_literature O) (carU_local_global_of_literature O))

theorem rallis_inner_product_convergent_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.RallisInnerProductConvergent :=
  UpperTheory.Lit.Rallis.RallisIPProof.rallis_of_dm (doubling_method O) UpperTheory.Lit.Sw47.convergent UpperTheory.Lit.weilThetaConvergence

theorem ray_character_artin_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.RayCharacterArtin :=
  GlobalTheory.Published.GlobalArtinReciprocity.rayCharacterArtin GlobalTheory.globalArtinReciprocity_holds

theorem regular_algebraic_purity_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.RegularAlgebraicPurity :=
  (GlobalTheory.regularAlgebraicPurity_of_clozel PositivityTheory.Lit1.ClozelPurity.clozelPurity PositivityTheory.Rg.Cz.clozelCohomological)

theorem square_integrable_segment_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.SquareIntegrableSegment :=
  PositivityTheory.Prw.squareIntegrableSegment_of (ess_square_integrable_segments_of_literature O)

theorem totally_disjoint_product_irreducible_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.TotallyDisjointProductIrreducible :=
  PositivityTheory.SlGl.totallyDisjointProductIrreducible_of_parts (GlobalTheory.geometricLemma_of_filtration PositivityTheory.Prw.bernsteinZelevinskyFiniteness_holds PositivityTheory.Geo.geometricLemmaFiltration) (PositivityTheory.RgGu.segmentRepresentation) (PositivityTheory.Groth.grothendieckRingPolynomial_of_seg (PositivityTheory.RgGu.segmentRepresentation))

theorem unlinked_product_irreducible_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.UnlinkedProductIrreducible :=
  (GlobalTheory.TotDisjUnlinked.main (totally_disjoint_product_irreducible_of_literature O))

theorem vol_ge_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.VolGe :=
  GlobalTheory.VolBr.volGe_of_hilbertSamuel (arith_hilbert_samuel_of_literature O) (ar_calc_of_literature O) GlobalTheory.nefNumerics_outright

theorem vol_nef_of_literature (O : OpenLiteratureStatements) : GlobalTheory.Published.VolNef :=
  GlobalTheory.Published.ArithHilbertSamuel.volNef (arith_hilbert_samuel_of_literature O)

theorem zarhin_statement (O : OpenLiteratureStatements) : GlobalTheory.CompanionTheory.Ar.GR.ZarhinStatement :=
  PositivityTheory.HtPt.Narrow.zarhin GlobalTheory.dualAbelianScheme

theorem theta_integrals_agree_and_local_matching_of_literature (O : OpenLiteratureStatements) : GlobalTheory.IndefiniteRowSideFullHecke.WeilTensorModels.ThetaIntegralsAgree ∧ GlobalTheory.IndefiniteRowSideFullHecke.WeilTensorModels.LocalMatching :=
  PositivityTheory.ThKR.theoremK_head2 PositivityTheory.RgEis.Hd.eisBL PositivityTheory.SiegelWeilFormula.Fin.siegelWeilStd

theorem greenberg_wiles_of_literature (O : OpenLiteratureStatements) : ReciprocityTheory.Gal.GreenbergWiles :=
  UpperTheory.Lit.greenbergWiles PositivityTheory.Lit1.PTN.poitouTateNormalised_holds PositivityTheory.Lit1.GEN.globalEulerChar_full GlobalTheory.LocalDualityAll.localTateDuality GlobalTheory.Laid.loceuler_holds GlobalTheory.Laid.locfin_holds

theorem literature_local (O : OpenLiteratureStatements) : _root_.GlobalTheory.Mem.LiteralAutomorphy.LocalRepresentationTheoryHypothesesAlt where
  bz := PositivityTheory.Prw.bernsteinZelevinskyFiniteness_holds
  bern := PositivityTheory.RgUd.All.bernsteinUnitaryProductIrreducible
  geo := GlobalTheory.CompanionTheory.GeoLink.geometricLemma
  zel := zelevinsky_polynomial_ring_of_literature O
  disj := totally_disjoint_product_irreducible_of_literature O
  mp := PositivityTheory.Prw.moyPrasadJacquetIso_holds
  temp := tempered_product_of_square_integrable_of_literature O
  seg := ess_square_integrable_segments_of_literature O
  sq := square_integrable_segment_of_literature O
  gen := generic_unlinked_gl_of_literature O
  multi := langlands_multisegments_of_literature O
  exh := langlands_exhaustion_gl_of_literature O
  cos := standard_cosocle_gl_of_literature O
  llc := O.localLanglandsExists
  conv := DiscreteGroups.sglob.LConv.localConverseGL
  dzi := depth_zero_induction_of_literature O
  brauer := GlobalTheory.BrauerZero.brauerDegreeZero
  chev := GlobalTheory.Published.chevalleyUnits'
  green := PositivityTheory.Stage1.PM.greenRegularCharacters

theorem literature_automorphy (O : OpenLiteratureStatements) : _root_.GlobalTheory.Mem.LiteralAutomorphy.GlobalAutomorphicGaloisHypotheses' where
  decay := GlobalTheory.RapidDecay.cuspRapidDecay
  hc := PositivityTheory.RgHf.harishChandraFinite
  fin := CuspFormAutomorphicBounds.automorphicFormsFiniteGL
  js := PositivityTheory.AdelicQuotientData.jacquetShalika
  cusp := RfCs.cuspidalSpectrumGL
  bc := UpperTheory.BaseChangeIdentities.baseChangeN
  gk := gelfand_kazhdan_dual_of_literature O
  gal := pair_u_of_literature O
  car := O.localGlobalRow
  pur := PositivityTheory.Lit1.ClozelPurity.clozelPurity
  coh := PositivityTheory.Rg.Cz.clozelCohomological
  art := GlobalTheory.globalArtinReciprocity_holds
  ray := PositivityTheory.Stage1.PM.rayClassFieldSt
  chA := hecke_l_adic_character_above_of_literature O
  chW := algebraic_character_wd_of_literature O
  berger := GlobalTheory.deRham_potentiallySemistable

theorem literature_cohomology (O : OpenLiteratureStatements) : GlobalTheory.Mem.LiteralAutomorphy.LitCoh where
  pt := PositivityTheory.Lit1.PTN.poitouTateNormalised_holds
  lf := GlobalTheory.Laid.locfin_holds
  lt := GlobalTheory.LocalDualityAll.localTateDuality
  le := GlobalTheory.Laid.loceuler_holds
  gf := PositivityTheory.Lit1.GF.globalFiniteness
  ge := PositivityTheory.Lit1.GEN.globalEulerChar_full
  uo := GlobalTheory.unramifiedOrthogonality_holds
  gw := greenberg_wiles_of_literature O
  lfK := CompanionTheory.LocalTateOrthogonality.Gcoh.top_locfin
  ltK := CompanionTheory.LocalTateOrthogonality.Gcoh.top_tate
  leK := CompanionTheory.LocalTateOrthogonality.Gcoh.top_euler
  bk := UpperTheory.Lit.blochKatoLocal

theorem literature_nonexistence (O : OpenLiteratureStatements) : _root_.GlobalTheory.Mem.LiteralAutomorphy.NonEndoscopicHypothesesAlt where
  loc := literature_local O
  aut := literature_automorphy O
  coh := literature_cohomology O
  join := join_out_of_literature O
  fe := GlobalTheory.Top.heckeTateFE

theorem published_results_analytic (O : OpenLiteratureStatements) : GlobalTheory.NRows.GeometricGaloisRepCompatibility where
  weil := GlobalTheory.weilRepresentationUnitaryPair
  ds := CompanionTheory.RgDs.B.discreteSeriesExists
  ana := GlobalTheory.CompanionTheory.Hypotheses₂.harishChandra_analyticity_density
  dsc := CompanionTheory.RgExh.discreteSeriesClassification
  trc := cusp_trace_class_of_literature O
  dm := GlobalTheory.dixmierMalliavinFactorisation_fromLibrary
  flath := flath_factorisation_of_literature O
  sw := UpperTheory.Lit.Sw47.weilUnitary
  dbl := doubling_method O
  udbl := GlobalTheory.UnramDoublingProof.unramifiedDoublingGL
  hl := PositivityTheory.Stage1.PM.heckeLPartialContinuation
  ht := GlobalTheory.HtCardProof.htCard

theorem published_results_local (O : OpenLiteratureStatements) : GlobalTheory.NLink.Hypotheses₂ where
  font := GlobalTheory.MemLoc.fontaineBcris
  artin := GlobalTheory.globalArtinReciprocity_holds
  bk := UpperTheory.Lit.blochKatoLocal
  tate := CompanionTheory.LocalTateOrthogonality.Gcoh.top_tate
  euler := CompanionTheory.LocalTateOrthogonality.Gcoh.top_euler
  fin := CompanionTheory.LocalTateOrthogonality.Gcoh.top_locfin
  bs := GlobalTheory.BSP.bhattScholzeIntegral

theorem published_results_eigen (O : OpenLiteratureStatements) : _root_.GlobalTheory.Fc.S0.UnitaryGroupThirdPlaceHypotheses where
  clozelCohomological := PositivityTheory.Rg.Cz.clozelCohomological
  greenCuspidal := PositivityTheory.Stage1.PM.greenCuspidal
  heckeLAdicCharacter := PositivityTheory.Stage1.PM.heckeLAdicCharacter
  chebotarevDegreeOne := GlobalTheory.Published.chebotarevDegreeOne'
  galoisRepOfPolarizedCuspidal := cusp_u_of_literature O
  baseChangeDefiniteUnitary := base_change_definite_unitary_group_of_literature O
  bhattScholzeCrystallineLattices := bhatt_scholze_crystalline_lattices_of_literature O
  heckeLAdicCharacterAbove := hecke_l_adic_character_above_of_literature O
  cuspRapidDecay := GlobalTheory.RapidDecay.cuspRapidDecay
  weilSiegelFormulaUnitary := UpperTheory.Lit.Sw47.weilUnitary
  siegelWeilUnitaryConvergent := UpperTheory.Lit.Sw47.convergent
  doublingMethod := doubling_method O
  unramifiedDoublingGL := GlobalTheory.UnramDoublingProof.unramifiedDoublingGL
  bernsteinZelevinskyFiniteness := PositivityTheory.Prw.bernsteinZelevinskyFiniteness_holds
  formalDegreeCompactDual := PositivityTheory.RgFd.B.formalDegreeCompactDual
  bernsteinUnitaryProductIrreducible := PositivityTheory.RgUd.All.bernsteinUnitaryProductIrreducible
  geometricLemmaFiltration := GlobalTheory.geometricLemmaFiltration_holds
  unlinkedProductIrreducible := unlinked_product_irreducible_of_literature O
  depthZeroJacquetInjective := GlobalTheory.DepthZeroJac.depthZeroJacquetInjective
  jacquetShalika := PositivityTheory.AdelicQuotientData.jacquetShalika
  automorphicFormsFiniteGL := CuspFormAutomorphicBounds.automorphicFormsFiniteGL
  localGlobalAboveL := carU_above_l_of_literature O
  regularAlgebraicPurity := regular_algebraic_purity_of_literature O
  globalArtinReciprocity := GlobalTheory.globalArtinReciprocity_holds
  heckeLAdicParameterAbove := hecke_l_adic_parameter_above_of_literature O
  deRhamPotSemistable := GlobalTheory.deRham_potentiallySemistable
  harishChandraFinite := PositivityTheory.RgHf.harishChandraFinite
  greenRegularCharacters := PositivityTheory.Stage1.PM.greenRegularCharacters
  zelevinskyPolynomialRing := zelevinsky_polynomial_ring_of_literature O
  rayClassFieldSt := PositivityTheory.Stage1.PM.rayClassFieldSt
  rayCharacterArtin := ray_character_artin_of_literature O
  genericUnitaryDualGL := PositivityTheory.Gud.Fin.genericUnitaryDualGL_holds
  standardCosocleGL := standard_cosocle_gl_of_literature O
  cheb := GlobalTheory.Published.cheb_holds
  discreteSeriesCover := CompanionTheory.RgExh.discreteSeriesCover
  harishChandraModules := PositivityTheory.Stage1.PM.harishChandraModules
  casselmanWallach := PositivityTheory.CWB.casselmanWallach
  weilRepresentationUnitaryPair := GlobalTheory.weilRepresentationUnitaryPair
  discreteSeriesExists := CompanionTheory.RgDs.B.discreteSeriesExists
  discreteSeriesClassification := CompanionTheory.RgExh.discreteSeriesClassification
  strongApproxSU := GlobalTheory.StrongApproxSUProof.strongApproxSU
  siegelWeilUnitaryConvergent2 := GlobalTheory.CompanionTheory.SW.siegelWeilUnitaryConvergent
  harishChandraAnalyticity := GlobalTheory.CompanionTheory.Hypotheses₂.harishChandra_analyticity_density
  cuspTraceClass := cusp_trace_class_of_literature O
  dixmierMalliavinFactorisation := GlobalTheory.dixmierMalliavinFactorisation_fromLibrary
  flathFactorisation := flath_factorisation_of_literature O
  cMCurveGoodOutsidePrimeSt := GlobalTheory.Published.cmCurveGoodOutsidePrime
  weberRayFieldSt := PositivityTheory.Prw.weberRayFieldSt_holds
  discreteSeriesCoverExists := CompanionTheory.RgDs.B.discreteSeriesCoverExists
  siegelWeilUnitarySchrodinger := PositivityTheory.SiegelWeilCoefficients.field
  siegelEisensteinContinuation := PositivityTheory.RgEis.Sp.Hd.siegelEisensteinContinuation
  siegelEisensteinSimplePole := trivial
  schurOrthogonalitySquareIntegrable := PositivityTheory.Stage1.PM.schurOrthogonalitySquareIntegrable
  litN := literature_nonexistence O
  toHypothesesX := published_results_analytic O
  nLink := published_results_local O
  depthZeroSupport' := GlobalTheory.SmGL.depthZeroSupport
  localFiniteness := GlobalTheory.Laid.locfin_holds
  localTateDuality := GlobalTheory.LocalDualityAll.localTateDuality
  localEulerChar := GlobalTheory.Laid.loceuler_holds

theorem published_results_first (O : OpenLiteratureStatements) : GlobalTheory.FunPr.ThetaLocalInputs where
  greenSeriesSt := green_series_st_of_literature O
  linnik := UpperTheory.Lit.linnik
  complexMultiplicationJSt := GlobalTheory.CompanionTheory.Published.complexMultiplicationJ
  cuspidalMirabolic := GlobalTheory.cuspidalMirabolic_holds
  weylBranching := PositivityTheory.Stage1.PM.weylBranching
  bernsteinUnitaryProductIrreducible := PositivityTheory.RgUd.All.bernsteinUnitaryProductIrreducible
  zelevinskyPolynomialRing := zelevinsky_polynomial_ring_of_literature O
  bernsteinZelevinskyFiniteness := PositivityTheory.Prw.bernsteinZelevinskyFiniteness_holds
  cuspTraceClass := cusp_trace_class_of_literature O
  flathFactorisation := flath_factorisation_of_literature O
  weilSiegelFormulaUnitary := UpperTheory.Lit.Sw47.weilUnitary
  rallisInnerProductConvergent := rallis_inner_product_convergent_of_literature O
  doublingMethod := doubling_method O
  unramifiedDoublingGL := GlobalTheory.UnramDoublingProof.unramifiedDoublingGL
  hermitianLocalGlobal := PositivityTheory.Stage1.PM.hermitianLocalGlobal
  quadraticClassFieldTheory := PositivityTheory.Stage1.PM.quadraticClassFieldTheory
  borelCasselman := PositivityTheory.Stage1.PM.borelCasselman
  radfordShufflePolynomial := PositivityTheory.Stage1.PM.radfordShufflePolynomial
  dixmierMalliavinFactorisation := GlobalTheory.dixmierMalliavinFactorisation_fromLibrary
  schurOrthogonalitySquareIntegrable := PositivityTheory.Stage1.PM.schurOrthogonalitySquareIntegrable
  heckeLPartialContinuation := PositivityTheory.Stage1.PM.heckeLPartialContinuation
  logDerOne := GlobalTheory.LogDerOneProof.logDerOne_holds
  kFiniteVectorsUnitary := GlobalTheory.KFinLinkPort.kFiniteVectors_irreducibleUnitary_unitaryGroupPQ
  discreteSeriesLowestKType := PositivityTheory.Prw.discreteSeriesLowestKType_holds
  holomorphicDiscreteSeries := GlobalTheory.HolDS.holomorphicDiscreteSeries_holds
  gKGlobalisation := GlobalTheory.gkGlobalisation_holds
  cuspBounded := PositivityTheory.Stage1.PM.cuspBounded
  strongApproxSU := GlobalTheory.StrongApproxSUProof.strongApproxSU
  heckeLEntireAndNonzeroAtOne := PositivityTheory.Stage1.PM.heckeLEntireAndNonzeroAtOne
  realMetaplecticRepresentation := PositivityTheory.Stage1.PM.realMetaplecticRepresentation
  cuspDecayBound := GlobalTheory.CuspGeo.cuspDecayBound
  gLHoweDuality := PositivityTheory.Stage1.PM.gLHoweDuality
  kudlaSplittingSplitUnitary := GlobalTheory.kudlaSplittingSplitUnitary
  metaplecticRepresentation := GlobalTheory.metaplecticRepresentation_holds
  harishChandraModules := PositivityTheory.Stage1.PM.harishChandraModules
  discreteSeriesCover := CompanionTheory.RgExh.discreteSeriesCover
  idealInvariantsOneOrbitSt := PositivityTheory.Prw.idealInvariantsOneOrbitSt_holds
  hermitianHassePrinciple := PositivityTheory.Stage1.PM.hermitianHassePrinciple
  stoneVonNeumann := PositivityTheory.Stage1.PM.stoneVonNeumann
  discreteSeriesUpqExists := CompanionTheory.RgDs.B.discreteSeriesUpqExists
  formalDegreeCompactDual := PositivityTheory.RgFd.B.formalDegreeCompactDual
  thetaRationalInvariance := PositivityTheory.Stage1.PM.thetaRationalInvariance
  discreteSeriesHermitianUnique := PositivityTheory.Prw.discreteSeriesHermitianUnique_holds
  discreteSeriesExists := CompanionTheory.RgDs.B.discreteSeriesExists
  harishChandraFinite := PositivityTheory.RgHf.harishChandraFinite
  cuspRapidDecay := GlobalTheory.RapidDecay.cuspRapidDecay
  weilRepresentationUnitaryPair := GlobalTheory.weilRepresentationUnitaryPair
  discreteSeriesCoverExists := CompanionTheory.RgDs.B.discreteSeriesCoverExists
  cuspDecaySobolev := PositivityTheory.Stage1.PM.cuspDecaySobolev
  casselmanWallach := PositivityTheory.CWB.casselmanWallach
  howeDualityReal := GlobalTheory.howeDualityReal_holds
  siegelSetUnitary := UpperTheory.Lit.siegelSetUnitary_of_core
  weilRepresentationExists := UpperTheory.Lit.weilRepresentationExists_pair

theorem published_results_arithmetic (O : OpenLiteratureStatements) : GlobalTheory.CovTop.PublishedHodgeBundleTheorems where
  p1 := GlobalTheory.toroidalCompactification_holds
  p2 := vol_ge_of_literature O
  p3 := vol_nef_of_literature O
  p4 := ar_calc_of_literature O
  p5 := PositivityTheory.DualRT.abelianDeRham
  p8 := PositivityTheory.Stage1.PM.rayClassFieldSt
  p12 := GlobalTheory.SS.semistableReductionSt
  p13 := GlobalTheory.StrongApproxSUProof.strongApproxSU
  p14 := green_series_st_of_literature O
  p16 := GlobalTheory.GoodMetric.goodChernWeil
  p19 := landherr_st_of_literature O
  p20 := GlobalTheory.QNorm.hasseNormSt
  p22 := GlobalTheory.semiAbelianHomExtension_holds
  p23 := GlobalTheory.Alc.inducedSimpleLowestAlcove
  p25 := GlobalTheory.AbLaw.principalPolarisation_unique_section
  p26 := GlobalTheory.abMulN_holds
  q1 := grothendieck_messing_of_literature O
  q4 := UpperTheory.Lit.prismaticDieudonneHodge
  q6 := kawamata_viehweg_of_literature O
  q7 := GlobalTheory.nefNumerics_outright
  q8 := GlobalTheory.l2ExtensionLogCanonical'
  q9 := arith_hilbert_samuel_of_literature O
  q10 := GlobalTheory.Published.chowFormExists_holds
  q11 := cycle_heights_of_literature O
  q13 := GlobalTheory.Published.serreHolomorphicSections_holds
  q15 := NadelVanishingSeparation.NSI.nadelVanishingAndNonKltDivisor
  q16 := PositivityTheory.ResPlug.WeightsCompactStabilizer.principalisation_closed
  q18 := PositivityTheory.FormalThickening.formalAlgebraisation

/-- Combine theta matching, the covolume bound and the automorphic window. -/

theorem every_character_of_literature_of_vWin (O : OpenLiteratureStatements)
    (hV : UpperTheory.Top.VWin) : UpperTheory.EveryCharacter := by
  have matching := theta_integrals_agree_and_local_matching_of_literature O
  have covolume := SelfIntersectionVolumeEstimates.topCovolSlim2_use_alt_alt
    PositivityTheory.Resplug.ResolutionBlowup.resolutionCharZero
    PositivityTheory.ResPlug.WeightsCompactStabilizer.principalisationCharZero_closed
    PositivityTheory.Tls2.Pl.poincareLelongInv
    PositivityTheory.Pf1.HilbertSamuelMoriwaki.hsUse_outright
    PositivityTheory.Pf1.HilbertSamuelMoriwaki.moriwakiBig_outright
    UpperTheory.Lit.farguesExact (zarhin_statement O) PositivityTheory.Tls2.Nef.nefRR
    GlobalTheory.siegelToroidalIntegral_holds GlobalTheory.TorKSField.toroidalForFanKS
    GlobalTheory.Nef.semiAbelianLieSeminegative NadelVanishingSeparation.NSI.pointSeparationPair
    (ar_degree_of_literature O) (published_results_arithmetic O) (grothendieck_deformation_of_literature O)
  exact UpperTheory.Lit.every_character_of_theta_integrals_local_matching
    (published_results_eigen O) (published_results_first O) matching.1 matching.2 covolume
    (local_langlands_gl_recT_exists_of_literature O) hV

end UpperTheory.LiteratureTheorems
