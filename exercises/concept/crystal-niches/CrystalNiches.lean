namespace CrystalNiches

/-- Returns whether a niche is full or empty.
   Arguments:
   1. `row`: the row of niches
   2. `i`: the number of the niche
-/
def nicheAt (row : Array Bool) (i : Nat) : String :=
  sorry --remove this line and implement the function

/-- Returns the row with a crystal in a niche.
   Arguments:
   1. `row`: the row of niches
   2. `i`: the number of the niche to fill
-/
def fill (row : Array Bool) (i : Nat) : Array Bool :=
  sorry --remove this line and implement the function

/-- Returns how many niches in `row` are empty. -/
def emptyNiches (row : Array Bool) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the empty niche in `row` closest to the middle, if there is one. -/
def bestEmptyNiche (row : Array Bool) : Option Nat :=
  sorry --remove this line and implement the function

end CrystalNiches
