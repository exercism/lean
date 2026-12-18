namespace FarmersMarket

structure Item where
  name : String
  price : Nat
  sold : Nat
  left : Nat
  deriving Repr

/-- Returns how many cents each item in `items` earned. -/
def earnings (items : List Item) : List Nat :=
  sorry --remove this line and implement the function

/-- Returns the names of the items in `items` with no units left. -/
def soldOut (items : List Item) : List String :=
  sorry --remove this line and implement the function

/-- Returns the number of cents earned by all items in `items`. -/
def revenue (items : List Item) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the name of the first item in `items` that sold no units, if there is one. -/
def firstUnsold (items : List Item) : Option String :=
  sorry --remove this line and implement the function

/-- Returns a line for each item to restock.
   Arguments:
   1. `items`: the items of the day
   2. `minimum`: the minimum number of units to keep
-/
def restockList (items : List Item) (minimum : Nat) : List String :=
  sorry --remove this line and implement the function

end FarmersMarket
