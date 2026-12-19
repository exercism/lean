namespace TravelPapers

/-- Returns the name as shown on a pass.
   Arguments:
   1. `first`: the first name
   2. `last`: the family name
-/
def displayName (first last : String) : String :=
  sorry --remove this line and implement the function

/-- Returns the trade as shown on a pass, using `TRAVELER` for an empty trade. -/
def tradeLabel (trade : String) : String :=
  sorry --remove this line and implement the function

/-- Returns the full pass line.
   Arguments:
   1. `first`: the first name
   2. `last`: the family name
   3. `trade`: the trade, which may be empty
   4. `number`: the pass number
-/
def passLine (first last trade : String) (number : Nat) : String :=
  sorry --remove this line and implement the function

/-- Returns whether the pass line has at most 30 characters.
   Arguments:
   1. `first`: the first name
   2. `last`: the family name
   3. `trade`: the trade, which may be empty
   4. `number`: the pass number
-/
def fitsOnSeal (first last trade : String) (number : Nat) : Bool :=
  sorry --remove this line and implement the function

end TravelPapers
