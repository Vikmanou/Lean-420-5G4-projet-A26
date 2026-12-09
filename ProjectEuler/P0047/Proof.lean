module

public import Mathlib
public meta import ProjectEuler.P0047.Solution

public section

namespace ProjectEuler.P0047

def QuatreDeSuite (n : Nat) : Prop :=
  ∀ i < 4, (n + i).primeFactors.card = 4

/-- L'énoncé de Project Euler -/
def EstLaReponse (n : Nat) : Prop :=
  QuatreDeSuite n ∧ ∀ m < n, ¬ QuatreDeSuite m

theorem reponse_correcte : EstLaReponse solve := by
  sorry

end ProjectEuler.P0047
