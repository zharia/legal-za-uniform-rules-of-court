import Lake
open Lake DSL

package «uniform-rules» where
  version := v!"0.1.0"
  defaultTargets := #[`SouthAfricanUniformRules]

lean_lib SouthAfricanUniformRules where
  srcDir := "lean"
  roots := #[`SouthAfricanUniformRules, `ProceduralFramework, `RuleSpecificModels]
