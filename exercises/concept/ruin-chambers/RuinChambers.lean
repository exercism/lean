namespace RuinChambers

-- Define the `Chamber` type here, with the constructors `rectangle`, `square` and `lShape`.

/-- Returns the area of `chamber`, in square meters. -/
def area (chamber : Chamber) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the length of the walls around `chamber`, in meters. -/
def wallLength (chamber : Chamber) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the chamber with every length multiplied by a factor.
   Arguments:
   1. `chamber`: the chamber to rescale
   2. `factor`: the factor to multiply every length by
-/
def rescale (chamber : Chamber) (factor : Nat) : Chamber :=
  sorry --remove this line and implement the function

/-- Returns the chamber with the larger area, or the first one when the areas are equal.
   Arguments:
   1. `a`: the first chamber
   2. `b`: the second chamber
-/
def largerChamber (a b : Chamber) : Chamber :=
  sorry --remove this line and implement the function

end RuinChambers
