module

public import Mathlib
public import Pe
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

/-- `Pe.inverse` (calculé chiffre par chiffre) donne bien `inverse`. -/
theorem inverseAux_eq (n acc : Nat) :
    Pe.inverseAux n acc =
      acc * 10 ^ (Nat.digits 10 n).length + Nat.ofDigits 10 (Nat.digits 10 n).reverse := by
  induction n using Nat.strong_induction_on generalizing acc with
  | _ n ih =>
    rw [Pe.inverseAux]
    split_ifs with h
    · subst h
      simp
    · rw [ih (n / 10) (by omega), Nat.digits_def' (n := n) (by norm_num) (by omega)]
      simp [Nat.ofDigits_append, pow_succ]
      ring

theorem inverse_eq (n : Nat) : inverse n = Pe.inverse n := by
  simp [inverse, Pe.inverse, inverseAux_eq]

/-- Tout `p < n` qui passe `Pe.carreReversible` est dans `Pe.candidats n`. -/
theorem mem_go (n : Nat) (acc : List Nat) (p : Nat)
    (h : (p < n ∧ Pe.carreReversible p = true) ∨ p ∈ acc) : p ∈ Pe.candidats.go n acc := by
  induction n generalizing acc with
  | zero => simpa [Pe.candidats.go] using h
  | succ k ih =>
    rw [Pe.candidats.go]
    apply ih
    rcases h with ⟨hlt, hc⟩ | hm
    · by_cases hpk : p = k
      · subst hpk
        right
        simp [hc]
      · left
        exact ⟨by omega, hc⟩
    · right
      split <;> simp [hm]

theorem reponse_correcte : EstLaReponse solve := by
  sorry

end ProjectEuler.P0808
