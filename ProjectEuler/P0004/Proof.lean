module

public import Mathlib
public meta import ProjectEuler.P0004.Solution

public section

namespace ProjectEuler.P0004

def EstPalindrome (n : Nat) : Prop :=
  (Nat.digits 10 n).reverse = Nat.digits 10 n

def ATroisChiffres (a : Nat) : Prop :=
  100 ≤ a ∧ a ≤ 999

/-- `n` est un palindrome fait avec deux nombres à 3 chiffres. -/
def EstPalindromeProduit (n : Nat) : Prop :=
  EstPalindrome n ∧ ∃ a b, ATroisChiffres a ∧ ATroisChiffres b ∧ a * b = n

/-- L'énoncé de Project Euler -/
def EstLaReponse (n : Nat) : Prop :=
  EstPalindromeProduit n ∧ ∀ m, EstPalindromeProduit m → m ≤ n

theorem reponse_correcte : EstLaReponse solve := by
  -- Calcule `solve`
  have h : solve = 906609 := by native_decide
  rw [h]
  unfold EstLaReponse
  -- 2 parties
  constructor
  · sorry -- si c'est un palindrome qui est le produit de deux nombres à 3 chiffres
  · sorry -- si aucun palindrome produit plus grand

end ProjectEuler.P0004
