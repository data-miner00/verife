theorem one_plus_one : 1 + 1 = 2 := by
  sorry

#eval 1 + 1

theorem one_plus_one2 : 1 + 1 = 2 := by
  decide

theorem one_plus_one3 : 1 + 1 = 2 := by
  simp

theorem one_plus_one4 : 1 + 1 = 2 := by
  omega

inductive MyNat where
  | zero : MyNat
  | succ : MyNat -> MyNat

def MyNat.add : MyNat -> MyNat -> MyNat
  | n, .zero => n
  | n, .succ m => .succ (MyNat.add n m)

def one : MyNat := .succ .zero
def two : MyNat := .succ (.succ .zero)

theorem my_one_plus_one : MyNat.add one one = two := by
  sorry

axiom one_plus_one_eq_three : 1 + 1 = 3

