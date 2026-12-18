namespace TideGate

-- Define the `Lantern` type here, with the constructors `red`, `amber` and `green`.

/-- Returns the color that comes after `lantern`. -/
def next (lantern : Lantern) : Lantern :=
  sorry --remove this line and implement the function

/-- Returns whether a traveler can pass.
   Arguments:
   1. `lantern`: the color of the lantern
   2. `hasToken`: whether the traveler holds a Builders' token
-/
def canPass (lantern : Lantern) (hasToken : Bool) : Bool :=
  sorry --remove this line and implement the function

/-- Returns how many heartbeats a color stays lit.
   Arguments:
   1. `lantern`: the color of the lantern
   2. `isStorm`: whether a storm is blowing
-/
def duration (lantern : Lantern) (isStorm : Bool) : Nat :=
  sorry --remove this line and implement the function

/-- Returns how many heartbeats a full cycle takes, depending on whether a storm is blowing. -/
def cycleTime (isStorm : Bool) : Nat :=
  sorry --remove this line and implement the function

end TideGate
