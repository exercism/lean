namespace ParkingGarage

/-- Returns whether a stay of `hours` hours is longer than 3 hours. -/
def isLongStay (hours : Nat) : Bool :=
  sorry --remove this line and implement the function

/-- Returns the price of one hour, for a stay of `hours` hours. -/
def hourlyRate (hours : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the total price of a stay.
   Arguments:
   1. `hours`: how many hours the car was parked
   2. `isWeekend`: whether the stay is on a weekend
-/
def fee (hours : Nat) (isWeekend : Bool) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the total price of a stay, but never more than 20 dollars.
   Arguments:
   1. `hours`: how many hours the car was parked
   2. `isWeekend`: whether the stay is on a weekend
-/
def cappedFee (hours : Nat) (isWeekend : Bool) : Nat :=
  sorry --remove this line and implement the function

end ParkingGarage
