module

public import Pe

/-!
https://projecteuler.net/problem=4

Trouver le plus grand palindrome qui est le produit de deux nombres à 3 chiffres.
-/

@[expose] public section

namespace ProjectEuler.P0004

def estPalindrome (n : Nat) : Bool :=
  Pe.reverseNum n == n

/-- Nombres à 3 chiffres du plus grand au plus petit : 999, 998, ..., 100 -/
def nombres : List Nat :=
  (List.range' 100 900).reverse

/-- Essayer tous les produits `a * b` et garder le plus grand -/
def solve : Nat := Id.run do
  let mut meilleur := 0
  for a in nombres do
    for b in nombres do
      if a * b > meilleur && estPalindrome (a * b) then
        meilleur := a * b
  return meilleur

#eval solve

end ProjectEuler.P0004
