namespace Quartermaster

structure Supply where
  name : String
  cost : Nat
  used : Nat
  left : Nat
  deriving Repr

/-- Returns what the used units of each supply in `supplies` cost, in coppers. -/
def costs (supplies : List Supply) : List Nat :=
  sorry --remove this line and implement the function

/-- Returns the names of the supplies in `supplies` with no units left. -/
def ranOut (supplies : List Supply) : List String :=
  sorry --remove this line and implement the function

/-- Returns what the used units of all `supplies` cost together, in coppers. -/
def totalCost (supplies : List Supply) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the name of the first supply in `supplies` of which no unit was used, if there is one. -/
def firstUnused (supplies : List Supply) : Option String :=
  sorry --remove this line and implement the function

/-- Returns a line for each supply to restock.
   Arguments:
   1. `supplies`: the supplies
   2. `minimum`: the minimum number of units to keep
-/
def restockList (supplies : List Supply) (minimum : Nat) : List String :=
  sorry --remove this line and implement the function

end Quartermaster
