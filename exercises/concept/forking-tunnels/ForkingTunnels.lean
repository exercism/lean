namespace ForkingTunnels

-- Define the `Cave` type here, with the constructors `deadEnd` and `chamber`.

/-- Returns how many chambers are in `cave`. -/
def chamberCount (cave : Cave) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the number of chambers on the longest way down through `cave`. -/
def depth (cave : Cave) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the hours of oil in all lamps of `cave` together. -/
def totalOil (cave : Cave) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the names of all chambers in `cave`, each chamber before the chambers behind it. -/
def route (cave : Cave) : List String :=
  sorry --remove this line and implement the function

/-- Returns the cave with oil added to every lamp.
   Arguments:
   1. `hours`: the hours of oil to add to each lamp
   2. `cave`: the cave
-/
def refill (hours : Nat) (cave : Cave) : Cave :=
  sorry --remove this line and implement the function

end ForkingTunnels
