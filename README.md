# 420-5G4-A26 Projet Final - Project Euler in Lean 4

http://projecteuler.net


## Setup

Requires VSCode with the [Lean 4 extension](https://marketplace.visualstudio.com/items?itemName=leanprover.lean4)
(`leanprover.lean4`, recommended in `.vscode/extensions.json`). The extension installs
`elan`, which fetches the toolchain pinned in `lean-toolchain` on first open.


## C helpers (FFI)

Usage:
```lean
module

public import Pe

@[expose] public section

def solve : Nat := (Pe.listPrimes 100).size

#eval solve
```
