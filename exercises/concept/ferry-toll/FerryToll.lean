namespace FerryToll

/-- Returns whether a crossing of `hours` hours is longer than 3 hours. -/
def isLongCrossing (hours : Nat) : Bool :=
  sorry --remove this line and implement the function

/-- Returns the price of one hour, for a crossing of `hours` hours. -/
def hourlyRate (hours : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the toll for a crossing.
   Arguments:
   1. `hours`: how many hours the crossing takes
   2. `atNight`: whether the crossing is at night
-/
def toll (hours : Nat) (atNight : Bool) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the toll for a crossing, but never more than 20 silver.
   Arguments:
   1. `hours`: how many hours the crossing takes
   2. `atNight`: whether the crossing is at night
-/
def cappedToll (hours : Nat) (atNight : Bool) : Nat :=
  sorry --remove this line and implement the function

end FerryToll
