namespace ExpeditionRations

/-- Returns the smallest number of 8-ration crates with enough rations for everyone.
   Arguments:
   1. `travelers`: the number of travelers
   2. `rationsEach`: how many rations each traveler needs
-/
def cratesToBuy (travelers rationsEach : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns how many rations are left over.
   Arguments:
   1. `travelers`: the number of travelers
   2. `rationsEach`: how many rations each traveler needs
-/
def spareRations (travelers rationsEach : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the price of the crates, in silver.
   Arguments:
   1. `travelers`: the number of travelers
   2. `rationsEach`: how many rations each traveler needs
-/
def supplyCost (travelers rationsEach : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the smallest whole number of silver coins each traveler pays.
   Arguments:
   1. `travelers`: the number of travelers, at least 1
   2. `rationsEach`: how many rations each traveler needs
-/
def costPerTraveler (travelers rationsEach : Nat) : Nat :=
  sorry --remove this line and implement the function

end ExpeditionRations
