namespace ProofGym

def boxesFor (cookies : Nat) : Nat := (cookies + 5) / 6

def isHeavy (boxes : Nat) : Bool := boxes > 4

def standardOrders : List Nat := [6, 12, 18, 24]

theorem dozen_boxes : boxesFor 12 = 2 := rfl

theorem ten_heavy : isHeavy 10 = true := by decide

theorem round_up : boxesFor 7 = 2 ∧ boxesFor 6 = 1 := ⟨rfl, rfl⟩

theorem thirteen_cookies : boxesFor 13 = 2 ∨ boxesFor 13 = 3 := Or.inr rfl

theorem standard_by_bike : ∀ n ∈ standardOrders, isHeavy (boxesFor n) = false := by decide

def allByBike (orders : List Nat) : Bool :=
  decide (∀ n ∈ orders, isHeavy (boxesFor n) = false)

end ProofGym
