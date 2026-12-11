module

public import Mathlib
public meta import ProjectEuler.P0808.Solution

public section

namespace ProjectEuler.P0808

def inverse (n : Nat) : Nat :=
  Nat.ofDigits 10 (Nat.digits 10 n).reverse

/-- La définition de Project Euler d'un carré premier réversible -/
def EstCarrePremierReversible (n : Nat) : Prop :=
  inverse n ≠ n ∧ (∃ p, p.Prime ∧ n = p ^ 2) ∧ (∃ q, q.Prime ∧ inverse n = q ^ 2)

/-- L'énoncé de Project Euler -/
def EstLaReponse (n : Nat) : Prop :=
  ∃ S : Finset Nat, S.card = 50 ∧ (∀ x ∈ S, EstCarrePremierReversible x) ∧
    (∀ x ∈ S, ∀ y, EstCarrePremierReversible y → y < x → y ∈ S) ∧ S.sum id = n

theorem reponse_correcte : EstLaReponse solve := by
  sorry

end ProjectEuler.P0808
