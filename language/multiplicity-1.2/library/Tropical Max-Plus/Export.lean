import Foundations.ADR.Core
import Foundations.ADR.Examples

/-!
# ADR Foundations Export

Utility to generate markdown documentation from ADR records.
-/
open System (FilePath)
open PIRTM.ADR

def exportADR (a : ADR) (outPath : FilePath) : IO Unit := do
  let consequencesStr := String.intercalate "\n" (a.consequences.map (fun c => "- " ++ c))
  let linksStr := String.intercalate "\n" (a.links.map (fun l => "- [" ++ l.label ++ "](" ++ l.uri ++ ")"))
  let supersedesStr := match a.supersedes with
    | some id => toString id
    | none => "none"
  let statusStr := match a.status with
    | ADRStatus.Proposed => "Proposed"
    | ADRStatus.Accepted => "Accepted"
    | ADRStatus.Deprecated => "Deprecated"
    | ADRStatus.Superseded => "Superseded"

  let content := s!"# {a.title}\n\n- **ID**: {a.id}\n- **Status**: {statusStr}\n- **Context**: {a.context}\n- **Decision**: {a.decision}\n- **Consequences**:\n{consequencesStr}\n- **Supersedes**: {supersedesStr}\n- **Links**:\n{linksStr}\n"
  IO.FS.writeFile outPath content

def exportAll : IO Unit := do
  let outDir := "docs/adr/generated"
  IO.FS.createDirAll outDir
  exportADR foundryIntegration (outDir ++ "/ADR-031-Foundry-Component-Integration.md")
  exportADR primeRecursiveFoundations (outDir ++ "/ADR-032-Prime-Recursive-Foundations-of-Existence.md")
  exportADR qmhesIntegration (outDir ++ "/ADR-033-QMHES-Integration.md")
  exportADR primeIndexedDialecticalSemantics (outDir ++ "/ADR-034-Prime-Indexed-Dialectical-Semantics.md")
  exportADR primeEncodedQuantumStates (outDir ++ "/ADR-035-Prime-Encoded-Quantum-States.md")
  exportADR primeStructuredTensorNetworkAutoencoder (outDir ++ "/ADR-036-Prime-Structured-Tensor-Network-Autoencoder.md")
  exportADR primeIndexedPhaseDissonance (outDir ++ "/ADR-037-Prime-Indexed-Phase-Dissonance.md")
  exportADR governanceManifold (outDir ++ "/ADR-038-Governance-Manifold-Fail-Closed-Control.md")
  exportADR cognitiveEconomy (outDir ++ "/ADR-039-Cognitive-Economy-Ethical-Projection.md")
  exportADR echoBraidFeedback (outDir ++ "/ADR-040-EchoBraid-Quantum-Feedback.md")
  exportADR multiplicityFloerOperator (outDir ++ "/ADR-041-Multiplicity-Floer-Differential-Operator.md")
  exportADR primeConstitutionalOrder (outDir ++ "/ADR-042-Prime-Constitutional-Order-CSL.md")
  exportADR lawfulRecursionLicense (outDir ++ "/ADR-043-Lawful-Recursion-License.md")
  exportADR registryReconciliation (outDir ++ "/ADR-044-Comprehensive-Registry-Reconciliation.md")
  exportADR uiUxIntegration (outDir ++ "/ADR-045-UI-UX-Integration-PIRTM.md")
  exportADR goldilocksFieldIntegration (outDir ++ "/ADR-046-The-Goldilocks-prime-field.md")
  exportADR sentinelIntegration (outDir ++ "/ADR-0047-Sedona-Spine-RSL-v5-Sentinel.md")
  exportADR wardMonitorStability (outDir ++ "/ADR-048-WardMonitor-Drift-Correction-Lyapunov-Stability.md")
  exportADR poseidon2Acceleration (outDir ++ "/ADR-049-Poseidon2-ZK-SNARK-Circuit-Proof-Acceleration.md")
  exportADR distributedGovernanceConsensus (outDir ++ "/ADR-050-Multi-Node-Distributed-Governance-Consensus.md")
  exportADR installationProtocol (outDir ++ "/ADR-051-Local-PC-Installation-Development-Protocol.md")
  exportADR acePetcIntegration (outDir ++ "/ADR-052-PIRTM-ACE-x-PETC-Safety-and-Lawfulness-Protocol.md")
  exportADR umcPmroRegulator (outDir ++ "/ADR-053-Universal-Multiplicity-Constant-LambdaM-and-PMRO-Operator.md")
  exportADR pincCdtSpacetime (outDir ++ "/ADR-054-Prime-Indexed-Noncommutative-Causal-Dynamical-Triangulations.md")
  exportADR aiRouterLogicLoop (outDir ++ "/ADR-075-AI-Router-Logic-Loop-Integration.md")
  exportADR controlledNaturalLanguage (outDir ++ "/ADR-076-Controlled-Natural-Language-CRMF-Ensemble.md")
  exportADR invertedDigitalTwin (outDir ++ "/ADR-077-Inverted-Digital-Twin-CRMF-Ensemble.md")
  exportADR maxPlusRouterCrmf (outDir ++ "/ADR-078-Max-Plus-Router-CRMF-Integration.md")
  exportADR maxPlusTropicalRouters (outDir ++ "/ADR-079-Max-Plus-Tropical-AI-Routers.md")
  exportADR tropicalMaxPlusAnalysis (outDir ++ "/ADR-080-Tropical-Max-Plus-Router-Analysis.md")
  exportADR conwayMoonshineAtlas (outDir ++ "/ADR-081-Conway-Moonshine-UOR-Atlas-Integration.md")
  exportADR mcpGateway (outDir ++ "/ADR-082-Consolidated-MCP-Gateway-Multiplexed-Transport.md")
  exportADR toolRegistry (outDir ++ "/ADR-083-Hierarchical-Tool-Registry-Canonical-Taxonomy.md")
  exportADR agentLifecycle (outDir ++ "/ADR-084-Autonomous-Coding-Agent-Lifecycle-R1-R6-Enforcer.md")
  exportADR contentAddressedInference (outDir ++ "/ADR-085-Unified-Content-Addressed-AI-Inference-Subsystem.md")
  exportADR zeroFloatExecution (outDir ++ "/ADR-086-Exact-Algebraic-Zero-Float-Neural-Execution.md")
  exportADR verifiableTelemetry (outDir ++ "/ADR-087-Verifiable-Agent-Telemetry-WardMonitor-Archivum-Receipts.md")
  exportADR developerErgonomics (outDir ++ "/ADR-088-Developer-Ergonomics-LSP-Antigravity-Wiring.md")
  exportADR hologramOsFrontend (outDir ++ "/ADR-089-Hologram-OS-Frontend-Desktop-Shell-Integration.md")
  exportADR hologramOsKernel (outDir ++ "/ADR-090-Hologram-OS-Kernel-Hardware-Subsystem-Integration.md")
  exportADR gitWorkflowProtocol (outDir ++ "/ADR-091-Git-Workflow-Webhook-Integration-Protocol.md")
  exportADR multiplicityTheoryExpansion (outDir ++ "/ADR-092-Multiplicity-Theory-Foundation-Expansion.md")
  exportADR dynamicPrimeCrypto (outDir ++ "/ADR-093-Dynamic-Prime-Cryptography-Post-Quantum-Encryption.md")
  exportADR observerTheoryArchitecture (outDir ++ "/ADR-094-Observer-Theory-Epistemic-Verification-Architecture.md")
  exportADR adrMechanizationPipeline (outDir ++ "/ADR-095-Automated-ADR-Mechanization-Reactive-Webhook-Pipeline.md")
  exportADR lexleanPackageSynthesis (outDir ++ "/ADR-096-Continuous-LexLean-Package-Synthesis-Daemon.md")
  exportADR prismpmArtifactPackaging (outDir ++ "/ADR-097-PrismPM-Artifact-Packaging-Daemon.md")
  exportADR projectToLexleanTranslation (outDir ++ "/ADR-098-Project-To-LexLean-Translation-Pipeline.md")
  exportADR eventBusOrchestrator (outDir ++ "/ADR-099-Unified-Constellation-Event-Bus-Orchestrator.md")


