module

public import Mathlib
public meta import ProjectEuler.P0003.Solution

public section

namespace ProjectEuler.P0003

/-- L'énoncé de Project Euler -/
def EstLaReponse (n : Nat) : Prop :=
  n ∈ Nat.primeFactors 600851475143 ∧ ∀ p ∈ Nat.primeFactors 600851475143, p ≤ n

theorem reponse_correcte : EstLaReponse solve := by
  sorry

end ProjectEuler.P0003
