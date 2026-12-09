module

public import Mathlib
public meta import ProjectEuler.P0001.Solution

public section

namespace ProjectEuler.P0001

/-- L'énoncé de Project Euler -/
def EstLaReponse (n : Nat) : Prop :=
  ∑ i ∈ Finset.range 1000 with (3 ∣ i ∨ 5 ∣ i), i = n

theorem reponse_correcte : EstLaReponse solve := by
  sorry

end ProjectEuler.P0001
