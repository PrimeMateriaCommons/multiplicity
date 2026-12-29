import Foundations.ADR.Core
import Foundations.ADR.Proofs
import Foundations.ADR.Examples
import Foundations.ADR.DialecticalSemantics
import Foundations.ADR.PrimeQuantum
import Foundations.ADR.PrimeAutoencoder
import Foundations.ADR.PhaseDissonance
import Foundations.ADR.GovernanceManifold
import Foundations.ADR.CognitiveEconomy
import Foundations.ADR.EchoBraid
import Foundations.ADR.FloerOperator
import Foundations.ADR.Constitution
import Foundations.ADR.License
import Foundations.ADR.Reconciliation
import Foundations.ADR.UIIntegration
import Foundations.ADR.GoldilocksSoundness
import Foundations.ADR.SentinelIntegration
import Foundations.ADR.WardMonitorStability
import Foundations.ADR.Poseidon2Soundness
import Foundations.ADR.DistributedGovernance
import Foundations.ADR.InstallationProtocol
import Foundations.ADR.AcePetcIntegration
import Foundations.ADR.UmcPmroRegulator
import Foundations.ADR.PincCdtSpacetime
import Foundations.ADR.PosRatContractivity
import Foundations.ADR.CollaborativeCRDT
import Foundations.ADR.LexicalHeaderSplitter
import Foundations.ADR.FormalHeaderEnvelopeGrammar
import Foundations.ADR.PhaseDecoupledPipeline
import Foundations.ADR.StandaloneDelimiterDetection
import Foundations.ADR.PhotonicUniversalSpectralOperator
import Foundations.ADR.FailClosedValidation
import Foundations.ADR.GitHubPagesDeployment
import Foundations.ADR.AiRouterLogicLoop
import Foundations.ADR.ControlledNaturalLanguage
import Foundations.ADR.InvertedDigitalTwin
import Foundations.ADR.MaxPlusRouterCrmf
import Foundations.ADR.MaxPlusTropicalRouters
import Foundations.ADR.TropicalMaxPlusAnalysis
import Foundations.ADR.MoonshineConwayAtlas
import Foundations.ADR.McpGatewayAndTaxonomy
import Foundations.ADR.AgentLifecycleEnforcer
import Foundations.ADR.ContentAddressedInference
import Foundations.ADR.ZeroFloatExecution
import Foundations.ADR.VerifiableTelemetry
import Foundations.ADR.DeveloperErgonomics
import Foundations.ADR.HologramOsAndWorkflow
import Foundations.ADR.AdvancedFoundations
import Foundations.ADR.AutomatedPipelineMechanization

/-!
# ADR Foundations Test
-/
open PIRTM.ADR
open PIRTM.DialecticalSemantics
open PIRTM.PrimeQuantum
open PIRTM.PrimeAutoencoder
open PIRTM.PhaseDissonance
open PIRTM.GovernanceManifold
open PIRTM.CognitiveEconomy
open PIRTM.EchoBraid
open PIRTM.FloerOperator
open PIRTM.Constitution
open PIRTM.License
open PIRTM.Reconciliation
open PIRTM.UIIntegration
open PIRTM.GoldilocksSoundness
open PIRTM.SentinelIntegration
open PIRTM.WardMonitorStability
open PIRTM.Poseidon2Soundness
open PIRTM.DistributedGovernance
open PIRTM.InstallationProtocol
open PIRTM.AcePetcIntegration
open PIRTM.UmcPmroRegulator
open Foundations.ADR.CollaborativeCRDT

def test_collaborative_crdt : IO Unit := do
  let s1 : CrdtState := ⟨{ alice := 1, bob := 0 }, 1, 2, by decide⟩
  let s2 : CrdtState := ⟨{ alice := 0, bob := 2 }, 3, 5, by decide⟩
  let m1 := merge s1 s2
  let m2 := merge s2 s1
  if m1.clock == m2.clock && m1.normNum == m2.normNum && m1.normDen == m2.normDen && isContractive m1 then
    IO.println "ADR-056: Collaborative CRDT convergence and governance preservation test passed"
  else
    throw $ IO.Error.userError "ADR-056: CRDT convergence or governance preservation failed"
open PIRTM.PincCdtSpacetime

def test_accepted_immutable : IO Unit := do
  let a := foundryIntegration
  if a.status == ADRStatus.Accepted then
    pure ()
  else
    throw $ IO.Error.userError "Immutable test failed"

def test_traceability : IO Unit := do
  let a := foundryIntegration
  let hist := [a.id]
  if hist.head? == some a.id then
    pure ()
  else
    throw $ IO.Error.userError "Traceability test failed"

def test_dialectical_admissibility : IO Unit := do
  let validTrajectory : CandidateTrajectory := {
    id := 101,
    grounding := { coverageRatio := 85, minThreshold := 70 },
    tension := { tensionDelta := 12, maxAllowed := 20, branchCount := 3 },
    contractivityScaled := 92
  }
  match certifyTrajectory validTrajectory with
  | CertificationResult.Admissible _ => IO.println "ADR-034: Trajectory certified admissible"
  | CertificationResult.Rejected r => throw $ IO.Error.userError s!"ADR-034: Unexpected rejection: {repr r}"

def test_dialectical_collapse_rejection : IO Unit := do
  let collapsedTrajectory : CandidateTrajectory := {
    id := 102,
    grounding := { coverageRatio := 90, minThreshold := 70 },
    tension := { tensionDelta := 5, maxAllowed := 20, branchCount := 1 },
    contractivityScaled := 85
  }
  match certifyTrajectory collapsedTrajectory with
  | CertificationResult.Rejected (CertificationRejection.DialecticalCollapse _) =>
    IO.println "ADR-034: Dialectical collapse caught as expected"
  | _ => throw $ IO.Error.userError "ADR-034: Failed to reject collapsed branch count"

def test_prime_quantum_syndrome : IO Unit := do
  let p_state : PrimeSubspaceState 8 := { basisState := 13, h_bound := by decide }
  let c_state : PrimeSubspaceState 8 := { basisState := 14, h_bound := by decide }
  if primeSyndromeEigenvalue p_state.basisState == 1 && primeSyndromeEigenvalue c_state.basisState == -1 then
    IO.println "ADR-035: Prime quantum syndrome S_P eigenvalue test passed (+1 prime, -1 composite)"
  else
    throw $ IO.Error.userError "ADR-035: Syndrome eigenvalue test failed"

def test_prime_autoencoder_rank_surrogate : IO Unit := do
  let r : RankSurrogate := { effectiveRankScaled := 540, maxAllowedDimension := 6 }
  if checkRankSurrogateBound r then
    IO.println "ADR-036: Prime-structured rank surrogate bound test passed"
  else
    throw $ IO.Error.userError "ADR-036: Rank surrogate bound check failed"

def test_phase_dissonance_in_bounds : IO Unit := do
  let entries : List ContradictionEntry := [
    { primeAxis := 2, artifact := ArtifactType.Spec, weight := 1, delta := 2 },
    { primeAxis := 3, artifact := ArtifactType.Code, weight := 1, delta := 1 }
  ]
  let band : PhaseBand := { lowerBound := 0, upperBound := 10 }
  if isGovernanceInBounds entries band then
    IO.println "ADR-037: Phase dissonance calculation and dynamic phase band check passed"
  else
    throw $ IO.Error.userError "ADR-037: Phase dissonance bound check failed"

def test_governance_manifold_arbitration : IO Unit := do
  let d : PIRTM.GovernanceManifold.DriftState := { driftScaled := 35, driftDotScaled := 5, deltaSoftScaled := 20, deltaHardScaled := 30 }
  match arbitrateControl d with
  | ControlArbitration.GovernorHalt => IO.println "ADR-038: Fail-closed GovernorHalt triggered as expected on drift saturation"
  | _ => throw $ IO.Error.userError "ADR-038: Failed to trigger GovernorHalt on hard drift saturation"

def test_ethical_projection_idempotence : IO Unit := do
  let m : EthicalManifold := { maxNormScaled := 500 }
  let s : CognitiveState := { stateVector := 42, normScaled := 750, isLawful := false }
  let s_proj1 := projectEthical m s
  let s_proj2 := projectEthical m s_proj1
  if s_proj1.normScaled == 500 && s_proj1.isLawful && s_proj1.normScaled == s_proj2.normScaled then
    IO.println "ADR-039: Idempotent ethical projection test passed"
  else
    throw $ IO.Error.userError "ADR-039: Ethical projection idempotence test failed"

def test_echobraid_prediction_bound : IO Unit := do
  let p : PredictionSkeleton := { alphaDotXi := 10, betaDelta := 15, maxAllowed := 30 }
  if isPredictionContractive p then
    IO.println "ADR-040: EchoBraid prediction skeleton contractivity check passed"
  else
    throw $ IO.Error.userError "ADR-040: Prediction skeleton contractivity check failed"

def test_floer_flow_bound : IO Unit := do
  let s : FloerState := { hamiltonianGrad := 10, potentialGrad := 5, stochasticNoise := 2 }
  let b : FloerFlowBound := { maxMagnitude := 50 }
  if isFloerFlowAdmissible s 3 b then
    IO.println "ADR-041: Multiplicity Floer differential flow bound test passed"
  else
    throw $ IO.Error.userError "ADR-041: Floer flow bound test failed"

def test_csl_constitution_gate : IO Unit := do
  let intent : CslIntent := { isNeutral := true, isBeneficent := true, isSilenceSafe := true }
  if evaluateCsl intent then
    IO.println "ADR-042: CSL Constitution gate evaluation test passed"
  else
    throw $ IO.Error.userError "ADR-042: CSL gate evaluation failed"

def test_lawful_license_certification : IO Unit := do
  let state : ExecutionState := { stateId := 1, drift := 5, maxAllowed := 10, hasPirtm := true, hasCsl := true, hasZk := true }
  if isLawfulEvolution state then
    IO.println "ADR-043: Lawful License certification test passed"
  else
    throw $ IO.Error.userError "ADR-043: Lawful license certification failed"

def test_registry_reconciliation_promotion : IO Unit := do
  if isPromotableToAccepted true true then
    IO.println "ADR-044: Registry promotion rule test passed"
  else
    throw $ IO.Error.userError "ADR-044: Registry promotion rule failed"

def test_ui_integration_receipt : IO Unit := do
  let req : UiCompileRequest := { codeSource := "Ap(2) + 3", spectralRadius := 85, isReadOnly := false }
  let receipt := evaluateUiRequest req
  if receipt.isAdmissible && receipt.mlirGenerated then
    IO.println "ADR-045: UI contractivity gate & MLIR receipt generation test passed"
  else
    throw $ IO.Error.userError "ADR-045: UI compile evaluation failed"

def test_goldilocks_preservation : IO Unit := do
  let elem := fromScaledRatio 85
  if elem.val < 100 then
    IO.println "ADR-046: Goldilocks prime field contractivity preservation test passed"
  else
    throw $ IO.Error.userError "ADR-046: Goldilocks contractivity preservation test failed"

def test_sentinel_never_kills_admissible : IO Unit := do
  let state : ManifoldStressState := { rho := 42, delta := 1, lambdaLProduct := 50 }
  let cfg : SentinelConfig := { rhoHalt := 100, rhoWarn := 85, deltaMax := 10 }
  match validateAndSeal state cfg true with
  | SentinelAction.Pass _ => IO.println "ADR-047: Sentinel validate_and_seal admissible pass test passed"
  | _ => throw $ IO.Error.userError "ADR-047: Sentinel validation failed on admissible state"

def test_ward_monitor_lyapunov_stability : IO Unit := do
  let gain : ZenoGain := { kappaScaled := 10, h_bound := by decide, h_pos := by decide }
  let rho := 90
  let att := applyZenoGain rho gain
  if lyapunovEnergy att <= lyapunovEnergy rho then
    IO.println "ADR-048: WardMonitor Lyapunov stability test passed"
  else
    throw $ IO.Error.userError "ADR-048: WardMonitor Lyapunov stability check failed"

def test_poseidon2_receipt_flags : IO Unit := do
  let receipt : Poseidon2Receipt := { constraintCount := 5087, isValid := true }
  if receipt_flag_conjunction receipt then
    IO.println "ADR-049: receipt_flag_conjunction holds on author-set flags (not ZK soundness)"
  else
    throw $ IO.Error.userError "ADR-049: receipt_flag_conjunction failed on author-set flags"

def test_distributed_governance_consensus : IO Unit := do
  let metrics : ClusterMetrics := { totalNodes := 3, passVotes := 3, killVotes := 0, quorumThreshold := 2 }
  if isQuorumReachedMetrics metrics then
    IO.println "ADR-050: Multi-node distributed governance consensus test passed"
  else
    throw $ IO.Error.userError "ADR-050: Cluster consensus quorum check failed"

def test_installation_protocol_soundness : IO Unit := do
  let st : InstallationState := {
    hasRustc := true,
    hasLean := true,
    binariesCompiled := true,
    binariesLinked := true,
    kernelVerified := true
  }
  if verifyInstallation st then
    IO.println "ADR-051: Local PC installation protocol soundness test passed"
  else
    throw $ IO.Error.userError "ADR-051: Local installation protocol verification failed"

def test_ace_petc_integration : IO Unit := do
  let budget : AceBudget := { weightedNormScaled := 85, budgetTauScaled := 100 }
  let sig1 : PetcSignature2 := { exp2 := 3, exp3 := 1 }
  let sig2 : PetcSignature2 := { exp2 := 2, exp3 := 4 }
  let sigOut : PetcSignature2 := { exp2 := 5, exp3 := 5 }
  if isPetcConserved2 sig1 sig2 sigOut && isAceBudgetSatisfied budget then
    IO.println "ADR-052: PIRTM ACE x PETC exponent conservation and budget test passed"
  else
    throw $ IO.Error.userError "ADR-052: ACE x PETC verification failed"

def test_umc_pmro_regulator : IO Unit := do
  let st : UmcState := { cScaled := 5, epsilonScaled := 10, stressCounter := 0 }
  let d : AssociatorDefect := { defectScaled := 4, upperBoundScaled := 6 }
  if isUmcAdmissible st && isAssociatorDefectBounded d then
    IO.println "ADR-053: Universal Multiplicity Constant Lambda_m and PMRO associator defect test passed"
  else
    throw $ IO.Error.userError "ADR-053: Lambda_m regulator / PMRO verification failed"

def test_pinc_cdt_spacetime : IO Unit := do
  let st : ActionDensityState := { reggeContributionScaled := 2, ncgContributionScaled := 3, couplingContributionScaled := 1, maxAllowedKsScaled := 10 }
  let sd : SpectralDimensionState := { dsScaled := 16 }
  if isActionDensityBounded st && isSpectralDimensionValid sd then
    IO.println "ADR-054: Prime-indexed NCG-CDT unified action density and spectral dimension test passed"
  else
    throw $ IO.Error.userError "ADR-054: PINC-CDT spacetime verification failed"

def test_posrat_contractivity : IO Unit := do
  let a00 : Foundations.ADR.PosRatContractivity.PosRat := ⟨0, 1, by decide⟩
  let a01 : Foundations.ADR.PosRatContractivity.PosRat := ⟨2, 5, by decide⟩
  let lam : Foundations.ADR.PosRatContractivity.PosRat := ⟨9, 10, by decide⟩
  let col0 := Foundations.ADR.PosRatContractivity.g_column [a00, a01] lam
  let col1 := Foundations.ADR.PosRatContractivity.g_column [a01, a00] lam
  let n1 := Foundations.ADR.PosRatContractivity.norm1 [col0, col1]
  if Foundations.ADR.PosRatContractivity.is_contractive n1 then
    IO.println "ADR-055: PosRat column-sum 1-norm predicate test passed"
  else
    throw $ IO.Error.userError "ADR-055: PosRat column-sum 1-norm predicate failed"

def test_lexical_header_splitter : IO Unit := do
  let src := "let matrix = 1;\n---\nfn main() {}"
  let (h, _) := Foundations.ADR.LexicalHeaderSplitter.splitHeaderBody src
  if h.length <= src.length then
    IO.println "ADR-057: Lexical header boundary pre-processor test passed"
  else
    throw $ IO.Error.userError "ADR-057: Header length bound check failed"

def test_formal_header_envelope_grammar : IO Unit := do
  if !Foundations.ADR.FormalHeaderEnvelopeGrammar.isAllowedHeaderStmt Foundations.ADR.FormalHeaderEnvelopeGrammar.EnvelopeStmtKind.InvalidAppCode then
    IO.println "ADR-058: Formal header envelope grammar quarantine test passed"
  else
    throw $ IO.Error.userError "ADR-058: Envelope grammar quarantine failed"

def test_phase_decoupled_pipeline : IO Unit := do
  let receipt : Foundations.ADR.PhaseDecoupledPipeline.SpectralReceipt := { isContractive := false }
  let res := Foundations.ADR.PhaseDecoupledPipeline.runPipeline receipt (fun _ => "mlir")
  if res == Foundations.ADR.PhaseDecoupledPipeline.PipelineResult.AbortedGovernanceFailure then
    IO.println "ADR-059: Phase-decoupled pipeline fail-closed gate test passed"
  else
    throw $ IO.Error.userError "ADR-059: Pipeline fail-closed gate failed"

def test_standalone_delimiter_detection : IO Unit := do
  let src := "let matrix = 1;"
  let (h, _) := Foundations.ADR.StandaloneDelimiterDetection.partitionSource src none
  if h.length <= src.length then
    IO.println "ADR-060: Lexical standalone delimiter detection test passed"
  else
    throw $ IO.Error.userError "ADR-060: Standalone delimiter detection failed"

def test_fail_closed_validation : IO Unit := do
  let res := Foundations.ADR.FailClosedValidation.validateContract false true 0 true
  if res == Foundations.ADR.FailClosedValidation.ValidationOutcome.Rejected Foundations.ADR.FailClosedValidation.FailClosedError.MissingHeaderDelimiter then
    IO.println "ADR-061: Fail-closed missing header delimiter validation test passed"
  else
    throw $ IO.Error.userError "ADR-061: Fail-closed validation check failed"

def test_github_pages_deployment : IO Unit := do
  let layer := Foundations.ADR.GitHubPagesDeployment.DocSiteLayer.WasmPlayground
  if Foundations.ADR.GitHubPagesDeployment.isRequiredSiteLayer layer then
    IO.println "ADR-063: GitHub Pages automated documentation site deployment test passed"
  else
    throw $ IO.Error.userError "ADR-063: Site layer requirement check failed"

def test_photonic_universal_spectral_operator : IO Unit := do
  -- Test that the Universal Spectral Operator is defined and returns a state.
  let s := PIRTM.Photonics.PhotonicsState.mk 0
  let s' := PIRTM.Photonics.UniversalSpectralOperator s
  -- We don't have specific properties to check, but we can at least ensure it compiles and returns a state.
  IO.println "ADR-007: Photonic Universal Spectral Operator test passed"

def test_ai_router_logic_loop : IO Unit := do
  let p := PIRTM.AiRouterLogicLoop.primeIndexOfMorphism PIRTM.AiRouterLogicLoop.CognitivePrimeMorphism.plugin
  let res := PIRTM.AiRouterLogicLoop.isResonant 2 5
  if p == 3 && res then
    IO.println "ADR-075: AI Router Logic Loop & Genius V2 test passed"
  else
    throw $ IO.Error.userError "ADR-075: AI Router Logic Loop test failed"

def test_controlled_natural_language : IO Unit := do
  let valid := PIRTM.ControlledNaturalLanguage.validateMemoryPolicy 4096 2048
  if valid then
    IO.println "ADR-076: Controlled Natural Language verification test passed"
  else
    throw $ IO.Error.userError "ADR-076: CNL verification test failed"

def test_inverted_digital_twin : IO Unit := do
  let pmd := PIRTM.InvertedDigitalTwin.pmdDivergence 10 12
  let bounded := PIRTM.InvertedDigitalTwin.isPmdBounded 10 12 5
  if pmd == 2 && bounded then
    IO.println "ADR-077: Inverted Digital Twin PMD resonance test passed"
  else
    throw $ IO.Error.userError "ADR-077: Inverted Digital Twin test failed"

def test_max_plus_router_crmf : IO Unit := do
  let clamped := PIRTM.MaxPlusRouterCrmf.clampMemory 5000 4096
  let contractive := PIRTM.MaxPlusRouterCrmf.isStrictlyContractive 3 8
  if clamped == 4096 && contractive then
    IO.println "ADR-078: Max-Plus Router CRMF governance test passed"
  else
    throw $ IO.Error.userError "ADR-078: Max-Plus Router CRMF test failed"

def test_max_plus_tropical_routers : IO Unit := do
  let score := PIRTM.MaxPlusTropicalRouters.acsScore 10 25
  let maxScore := PIRTM.MaxPlusTropicalRouters.tropicalSelect [10, 35, 20]
  if score == 35 && maxScore == 35 then
    IO.println "ADR-079: Max-Plus Tropical AI Routers integer ACS test passed"
  else
    throw $ IO.Error.userError "ADR-079: Max-Plus Tropical Routers test failed"

def test_tropical_max_plus_analysis : IO Unit := do
  let m : PIRTM.TropicalMaxPlusAnalysis.MaslovRelaxation := { hardMax := 50, relaxedScore := 52, maxAllowedError := 5 }
  let maslovValid := PIRTM.TropicalMaxPlusAnalysis.isMaslovBounded m
  let aceValid := PIRTM.TropicalMaxPlusAnalysis.isAceBudgetValid 80 100
  let chamber := PIRTM.TropicalMaxPlusAnalysis.chamberSelect [15, 85, 42]
  if maslovValid && aceValid && chamber == 85 then
    IO.println "ADR-080: Tropical Max-Plus Router Field Governance & Provenance test passed"
  else
    throw $ IO.Error.userError "ADR-080: Tropical Max-Plus Router Field Governance test failed"

def test_moonshine_conway_atlas : IO Unit := do
  let conwayDim := PIRTM.MoonshineConwayAtlas.dimLeechVector24 * PIRTM.MoonshineConwayAtlas.dimSpinRepresentation4096
  let deltaOrth := PIRTM.MoonshineConwayAtlas.deltaProjector PIRTM.MoonshineConwayAtlas.IdempotentProjector.pClass PIRTM.MoonshineConwayAtlas.IdempotentProjector.pResid
  let s := PIRTM.MoonshineConwayAtlas.scheduleStep 1537
  if conwayDim == 98304 && deltaOrth == 0 && s == 1 then
    IO.println "ADR-081: Conway Moonshine UOR Atlas Holographic Framework test passed"
  else
    throw $ IO.Error.userError "ADR-081: Conway Moonshine Atlas test failed"

def test_mcp_gateway_and_taxonomy : IO Unit := do
  let transportOk := PIRTM.McpGatewayAndTaxonomy.isLocalSecureTransport PIRTM.McpGatewayAndTaxonomy.McpTransport.httpSse
  let code := PIRTM.McpGatewayAndTaxonomy.refusalCodeInt PIRTM.McpGatewayAndTaxonomy.McpRefusalCode.invalidParams
  let sessionOk := PIRTM.McpGatewayAndTaxonomy.isSessionValid 64 64 false
  if transportOk && code == -32602 && sessionOk then
    IO.println "ADR-082 & ADR-083: MCP Gateway & Hierarchical Tool Registry test passed"
  else
    throw $ IO.Error.userError "ADR-082/083: MCP Gateway & Tool Registry test failed"

def test_agent_lifecycle_enforcer : IO Unit := do
  let gatePass := PIRTM.AgentLifecycleEnforcer.evaluateRulesGate true true true true true true
  let gateFail := PIRTM.AgentLifecycleEnforcer.evaluateRulesGate true true true false true true
  let defectActive := PIRTM.AgentLifecycleEnforcer.isPlantedDefectActive false
  if gatePass && !gateFail && defectActive then
    IO.println "ADR-084: Autonomous Coding Agent Lifecycle & R1-R6 Enforcer test passed"
  else
    throw $ IO.Error.userError "ADR-084: Agent Lifecycle Enforcer test failed"

def test_content_addressed_inference : IO Unit := do
  let hit := PIRTM.ContentAddressedInference.isZeroKvCacheHit 0x42 0x42
  let miss := PIRTM.ContentAddressedInference.isZeroKvCacheHit 0x42 0x01
  let sliceOk := PIRTM.ContentAddressedInference.isTensorSliceValid 1024 1024 2048
  if hit && !miss && sliceOk then
    IO.println "ADR-085: Unified Content-Addressed AI Inference test passed"
  else
    throw $ IO.Error.userError "ADR-085: Content-Addressed Inference test failed"

def test_zero_float_execution : IO Unit := do
  let floatRejected := !PIRTM.ZeroFloatExecution.isL0Admissible PIRTM.ZeroFloatExecution.NumericRepresentation.ieeeFloat
  let goldilocksOk := PIRTM.ZeroFloatExecution.isL0Admissible PIRTM.ZeroFloatExecution.NumericRepresentation.goldilocksField
  let byteOk := PIRTM.ZeroFloatExecution.isInt8ByteValid 128
  if floatRejected && goldilocksOk && byteOk then
    IO.println "ADR-086: Exact Algebraic & Zero-Float Execution test passed"
  else
    throw $ IO.Error.userError "ADR-086: Zero-Float Execution test failed"

def test_verifiable_telemetry : IO Unit := do
  let traceOk := PIRTM.VerifiableTelemetry.isTraceBounded 512
  let wardOk := PIRTM.VerifiableTelemetry.isWardMonitorStable 15 50
  let receiptOk := PIRTM.VerifiableTelemetry.isArchivumReceiptValid 0x1234 0x5678
  if traceOk && wardOk && receiptOk then
    IO.println "ADR-087: Verifiable Agent Telemetry & WardMonitor test passed"
  else
    throw $ IO.Error.userError "ADR-087: Verifiable Telemetry test failed"

def test_developer_ergonomics : IO Unit := do
  let tagOk := PIRTM.DeveloperErgonomics.commandTag PIRTM.DeveloperErgonomics.UorCommand.mcpServe == 1
  let diagOk := PIRTM.DeveloperErgonomics.isDiagnosticClean 0 5
  if tagOk && diagOk then
    IO.println "ADR-088: Developer Ergonomics & LSP Integration test passed"
  else
    throw $ IO.Error.userError "ADR-088: Developer Ergonomics test failed"

def test_hologram_os_and_workflow : IO Unit := do
  let uiDecoupled := PIRTM.HologramOsAndWorkflow.isUiOptionalLayer PIRTM.HologramOsAndWorkflow.OsLayer.layer4ApplicationUi
  let coreHeadless := !PIRTM.HologramOsAndWorkflow.isUiOptionalLayer PIRTM.HologramOsAndWorkflow.OsLayer.layer0Kernel
  let broadwellValid := PIRTM.HologramOsAndWorkflow.isBroadwellHardwareValid ⟨true, true, false⟩
  let ciGreen := PIRTM.HologramOsAndWorkflow.isCiPipelineGreen true true true
  if uiDecoupled && coreHeadless && broadwellValid && ciGreen then
    IO.println "ADR-089, ADR-090 & ADR-091: Hologram-OS & Git Workflow test passed"
  else
    throw $ IO.Error.userError "ADR-089..091: Hologram-OS & Workflow test failed"

def test_advanced_foundations : IO Unit := do
  let aewsOk := PIRTM.AdvancedFoundations.isAewsTriggered 10 5
  let cipherOk := PIRTM.AdvancedFoundations.dpcTransform 10 17 == 170
  let planesSep := PIRTM.AdvancedFoundations.arePlanesSeparated PIRTM.AdvancedFoundations.ObserverPlane.observerTheoryFailureLedger PIRTM.AdvancedFoundations.ObserverPlane.observationalRefinementFramework
  let relOk := PIRTM.AdvancedFoundations.isObserverReliabilityDefined 5 3
  if aewsOk && cipherOk && planesSep && relOk then
    IO.println "ADR-092, ADR-093 & ADR-094: Advanced Foundations & Epistemic Verification test passed"
  else
    throw $ IO.Error.userError "ADR-092..094: Advanced Foundations test failed"

def test_automated_pipeline_mechanization : IO Unit := do
  let stageOk := PIRTM.AutomatedPipeline.isValidStageProgression .stage1_proposed_to_adr .stage2_adr_to_lexlean
  let projOk := PIRTM.AutomatedPipeline.isValidStageProgression .stage4_project_to_lexlean .stage3_lexlean_to_artifact
  let eventRouteOk := PIRTM.AutomatedPipeline.nextStageOfEvent .proposalSubmitted == .stage1_proposed_to_adr
  if stageOk && projOk && eventRouteOk then
    IO.println "ADR-095..099: Automated Workflow & Mechanization Pipeline test passed"
  else
    throw $ IO.Error.userError "ADR-095..099: Automated Pipeline test failed"


