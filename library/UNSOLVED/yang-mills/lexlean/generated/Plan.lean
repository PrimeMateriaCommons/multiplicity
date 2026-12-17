module
public import Init
public import YangMills.Governance
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 1000000000
namespace YangMills.Plan

public inductive PhaseId where
  | PhaseGovernanceAndScaffold
  | PhaseDomainCore
  | PhaseSpectralLayer
  | PhaseOscillatorAndMassDiagnostics
  | PhaseFeedbackEngine
  | PhaseReportingAndTraceability
  | PhaseHardening
  | PhaseReleaseAndHandover

public inductive GateId where
  | GateStrictTypeCoverage
  | GateLint
  | GateDomainLineCoverage
  | GateOverallLineCoverage
  | GatePropertyExamplesPerLaw
  | GateOracleResidual
  | GateReproducibility
  | GateForbiddenClaims
  | GateTraceabilityCoverage
  | GatePublicAPIDocumentation
  | GateSBOMAndAttestation

public structure PhaseRecord where
  index : Nat
  gateCount : Nat
  complete : Bool

@[expose] public def phaseCount : Nat := 8

@[expose] public def qualityGateCount : Nat := 11

@[expose] public def defaultPhase : PhaseRecord := ({ index := 0, gateCount := 11, complete := false } : PhaseRecord)

public theorem planInventory : ((phaseCount = 8) /\ (qualityGateCount = 11)) := by
  constructor
  ·
    decide
  ·
    decide

public theorem initialPhaseIncomplete : ((defaultPhase).complete = false) := by
  decide

end YangMills.Plan
