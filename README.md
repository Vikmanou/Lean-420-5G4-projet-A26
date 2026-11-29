# 420-5G4-A26 Projet Final - Project Euler in Lean 4

http://projecteuler.net


## Usage

```sh
lake exe cache get
lake build
```

Check 1 file:
```sh
lake build ProjectEuler.P0002.Proof
```

## C helpers (FFI)

Usage:
```lean
module

public import Pe

@[expose] public section

def solve : Nat := (Pe.listPrimes 100).size

#eval solve
```
