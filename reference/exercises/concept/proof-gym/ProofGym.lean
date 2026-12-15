namespace ProofGym

def boxesFor (cookies : Nat) : Nat := (cookies + 5) / 6

def isHeavy (boxes : Nat) : Bool := boxes > 4

def standardOrders : List Nat := [6, 12, 18, 24]

theorem dozen_boxes : boxesFor 12 = 2 :=
  sorry --remove this line and implement the proof

theorem ten_heavy : isHeavy 10 = true :=
  sorry --remove this line and implement the proof

theorem round_up : boxesFor 7 = 2 ∧ boxesFor 6 = 1 :=
  sorry --remove this line and implement the proof

theorem thirteen_cookies : boxesFor 13 = 2 ∨ boxesFor 13 = 3 :=
  sorry --remove this line and implement the proof

theorem standard_by_bike : ∀ n ∈ standardOrders, isHeavy (boxesFor n) = false :=
  sorry --remove this line and implement the proof

/-- Returns whether every order in `orders` can go by bike. -/
def allByBike (orders : List Nat) : Bool :=
  sorry --remove this line and implement the function

end ProofGym
