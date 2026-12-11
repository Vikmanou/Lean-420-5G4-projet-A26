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

end Pe
