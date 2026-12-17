module
public import Init
public import YangMills.Adr
public import YangMills.Governance
public import YangMills.Plan
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 1000000000
namespace YangMills.Main

@[expose] public def governanceTotal : Nat := YangMills.Governance.boundaryCount

@[expose] public def planTotal : Nat := (YangMills.Plan.phaseCount + YangMills.Plan.qualityGateCount)

@[expose] public def adrTotal : Nat := YangMills.Adr.decisionCount

@[expose] public def compileManifest : Nat := ((governanceTotal + planTotal) + adrTotal)

public theorem manifestTotal : (compileManifest = 38) := by
  decide

end YangMills.Main
