namespace BrassPeddler

/-- Returns the name of the ware with `code`, or `"unknown"`. -/
def wareName (code : Nat) : String :=
  sorry --remove this line and implement the function

/-- Returns the shelf picked by `lever`, or 0 for any other character. -/
def shelfOf (lever : Char) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the price of a ware, in silver.
   Arguments:
   1. `shelf`: the shelf of the ware
   2. `hasToken`: whether the customer holds a Builders' token
-/
def price (shelf : Nat) (hasToken : Bool) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the message shown after returning a number of coins. -/
def changeMessage : Nat → String :=
  sorry --remove this line and implement the function

end BrassPeddler
