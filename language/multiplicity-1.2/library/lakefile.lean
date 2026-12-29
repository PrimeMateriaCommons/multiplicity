import Lake
open Lake DSL

package multiplicity where

@[default_target]
lean_lib Core where
  roots := #[
    `Core.Axioms,
    `Core.Contractivity,
    `Core.GramMonotonicity,
    `Core.GravitationalCoupling,
    `Core.RatInterval,
    `Core.HeaderDelimiter,
    `Core.EnvelopeGrammar,
    `Core.DecoupledPipeline,
    `Core.StandaloneDelimiter,
    `Core.FailClosedValidation,
    `Core.HundianSocialPhysics,
    `Core.EnergyLedger,
    `Core.PrimeGeometry,
    `Core.DCGF,
    `Core.GateR,
    `Core.MoralPhysics
  ]

@[default_target]
lean_lib Multiplicity where
  roots := #[
    `Multiplicity,
    `Multiplicity.PrimeMonoid,
    `Multiplicity.OpenCore,
    `Multiplicity.Derivation,
    `Multiplicity.CoreOperator,
    `Multiplicity.NormBounds,
    `Multiplicity.SubstrateLawfulness,
    `Multiplicity.SectorSpecialization,
    `Multiplicity.MOCRecipes,
    `Multiplicity.EthicalGuardrails,
    `Multiplicity.PrismEXPWEH,
    `Multiplicity.QuiverRep,
    `Multiplicity.SchurLemma,
    `Multiplicity.PathAlgebra,
    `Multiplicity.Quiver.PathAlgebra,
    `Multiplicity.RamanujanHecke,
    `Multiplicity.Archivum,
    `Multiplicity.Representation.WeightSpace,
    `Multiplicity.Representation.PathAmplitude,
    `Multiplicity.Representation.VermaBinding,
    `Multiplicity.SheafObstruction,
    `Multiplicity.QuantumTunneling.Factorization,
    `Multiplicity.QuantumTunneling.ShiftControl,
    `Multiplicity.QuantumTunneling.SpectralMoment,
    `Multiplicity.MarkovCategory,
    `Multiplicity.SpectralTriple,
    `Multiplicity.TropicalGeometry,
    `Multiplicity.CulturalMath,
    `Multiplicity.DessinsEnfants,
    `Multiplicity.TropicalOperator,
    `Multiplicity.TropicalAdvanced,
    `Multiplicity.MOC.Core,
    `Multiplicity.MOC.GeniusWrapper,
    `Multiplicity.MOC.Transpiler,
    `Multiplicity.MOC.ThresholdPWEH,
    `Multiplicity.MOC.HigherOrderCSL,
    `Multiplicity.MOC.Poseidon2,
    `Multiplicity.MOC.CNLCompiler,
    `Multiplicity.MOC.VaultContract
  ]

@[default_target]
lean_lib SemanticGovernance where
  roots := #[
    `SemanticGovernance.Core,
    `SemanticGovernance.FockSemantics,
    `SemanticGovernance.RecurrenceContractivity
  ]

@[default_target]
lean_lib PrismEX where
  roots := #[
    `PrismEX.Stability,
    `PrismEX.PolicyProjector,
    `PrismEX.LieAlgebra
  ]

@[default_target]
lean_exe test where
  root := `MultiplicityTest
