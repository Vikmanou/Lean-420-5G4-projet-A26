module

public import Pe

/-!
https://projecteuler.net/problem=808
-/

@[expose] public section

namespace ProjectEuler.P0808

def racine (n : Nat) : Nat :=
  (Float.sqrt n.toFloat).toUInt64.toNat

def estCarreDePremier (n : Nat) : Bool :=
  let r := racine n
  [r - 1, r, r + 1].any fun q => q * q == n && Pe.isPrime q

def estCarreReversible (p : Nat) : Bool :=
  let c := p * p
  let inverse := Pe.reverseNum c
  inverse != c && estCarreDePremier inverse

def solve : Nat :=
  let carres := ((Pe.listPrimes 32000000).toList.filter estCarreReversible).map (fun p => p * p)
  (carres.take 50).foldl (· + ·) 0

#eval (carres50).length
#eval carres50
#eval solve

end ProjectEuler.P0808
