import Lake
open Lake DSL

package RH_A4_Formal where
  leanOptions := #[
    ⟨`autoImplicit, false⟩
  ]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git"

@[default_target]
lean_lib RH_A4_Formal where
  roots := #[`RH-A4]
