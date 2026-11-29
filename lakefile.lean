import Lake
open System Lake DSL

package ProjectEuler where
  version := v!"0.1.0"

require "leanprover-community" / "mathlib" @ git "v4.36.0"

-- `ffi/pe.c` compiled with C compiler bundled with Lean (leanc).
target pe.o pkg : FilePath := do
  buildLeanO (pkg.buildDir / "pe.o") (← inputTextFile (pkg.dir / "ffi" / "pe.c")) #[] #["-fPIC", "-O2"]

lean_lib Pe where
  precompileModules := true
  moreLinkObjs := #[pe.o]

@[default_target]
lean_lib ProjectEuler where
  globs := #[.submodules `ProjectEuler]
