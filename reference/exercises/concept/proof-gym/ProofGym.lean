namespace ProofGym

def double (n : Nat) : Nat := n + n

def isSmall (n : Nat) : Bool := n < 10

def squares : List Nat := [0, 1, 4, 9, 16]

theorem double_three : double 3 = 6 :=
  sorry -- replace `sorry` with your proof

theorem small_three : isSmall 3 = true :=
  sorry -- replace `sorry` with your proof

theorem double_and_small : double 2 = 4 ∧ isSmall 4 = true :=
  sorry -- replace `sorry` with your proof

theorem double_one : double 1 = 3 ∨ double 1 = 2 :=
  sorry -- replace `sorry` with your proof

theorem squares_below : ∀ x ∈ squares, x < 20 :=
  sorry -- replace `sorry` with your proof

/- Returns whether every number in `xs` is less than 10. -/
def allSmall (xs : List Nat) : Bool :=
  sorry -- replace `sorry` with your implementation

end ProofGym
