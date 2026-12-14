namespace ProofGym

def double (n : Nat) : Nat := n + n

def isSmall (n : Nat) : Bool := n < 10

def squares : List Nat := [0, 1, 4, 9, 16]

theorem double_three : double 3 = 6 := rfl

theorem small_three : isSmall 3 = true := by decide

theorem double_and_small : double 2 = 4 ∧ isSmall 4 = true := ⟨rfl, rfl⟩

theorem double_one : double 1 = 3 ∨ double 1 = 2 := Or.inr rfl

theorem squares_below : ∀ x ∈ squares, x < 20 := by decide

def allSmall (xs : List Nat) : Bool :=
  decide (∀ x ∈ xs, x < 10)

end ProofGym
