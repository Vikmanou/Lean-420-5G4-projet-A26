module

public section

namespace Pe

@[extern "pe_is_prime"]
opaque isPrime (n : @& Nat) : Bool

@[extern "pe_reverse_num"]
opaque reverseNum (n : @& Nat) : Nat

@[extern "pe_list_primes"]
opaque listPrimes (n : @& Nat) : Array Nat

@[extern "pe_get_smallest_prime_factors_sieve"]
opaque getSmallestPrimeFactorsSieve (n : @& Nat) : Array Nat

@[extern "pe_distinct_prime_factors"]
opaque distinctPrimeFactors (spf : @& Array Nat) (n : @& Nat) : Array Nat

/-- `inverseAux n acc` ajoute les chiffres de `n`, à l'envers, à la fin de `acc`. -/
@[expose] def inverseAux (n acc : Nat) : Nat :=
  if n = 0 then acc else inverseAux (n / 10) (acc * 10 + n % 10)

/-- `n` écrit à l'envers, en Lean pur (donc on peut faire des preuves dessus). -/
@[expose] def inverse (n : Nat) : Nat :=
  inverseAux n 0

/-- `p * p` n'est pas un palindrome et son inverse est un carré. -/
@[expose] def carreReversible (p : Nat) : Bool :=
  let c := p * p
  inverse c != c && Nat.sqrt (inverse c) * Nat.sqrt (inverse c) == inverse c

/-- Les `p < n` tels que `carreReversible p`. Le module est compilé en code natif,
    donc la boucle est rapide même pour des millions de valeurs. -/
@[expose] def candidats (n : Nat) : List Nat :=
  go n []
where
  go : Nat → List Nat → List Nat
    | 0, acc => acc
    | k + 1, acc => go k (if carreReversible k then k :: acc else acc)

end Pe
