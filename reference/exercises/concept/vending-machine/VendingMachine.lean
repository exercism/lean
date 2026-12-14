namespace VendingMachine

/- Returns the name of the snack with `code`, or `"unknown"`. -/
def snackName (code : Nat) : String :=
  sorry -- replace `sorry` with your implementation

/- Returns the row picked by the key `button`, or 0 for any other key. -/
def rowOf (button : Char) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the price of a snack, in dollars.
   Arguments:
   1. `row`: the row of the snack
   2. `isMember`: whether the customer has a member card
-/
def price (row : Nat) (isMember : Bool) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the message shown after returning a number of coins. -/
def changeMessage (coins : Nat) : String :=
  sorry -- replace `sorry` with your implementation

end VendingMachine
