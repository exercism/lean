namespace OilCistern

structure Cistern where
  capacity : Nat
  level : IO.Ref Nat

/-- Builds a full cistern that holds `capacity` measures of oil. -/
def Cistern.new (capacity : Nat) : IO Cistern :=
  sorry --remove this line and implement the function

/-- Draws oil from a cistern, and returns how many measures came out.
   Arguments:
   1. `cistern`: the cistern
   2. `measures`: the measures of oil that are asked for
-/
def Cistern.draw (cistern : Cistern) (measures : Nat) : IO Nat :=
  sorry --remove this line and implement the function

/-- Fills `cistern` to the brim, and returns how many measures went in. -/
def Cistern.refill (cistern : Cistern) : IO Nat :=
  sorry --remove this line and implement the function

/-- Fills lamps from a cistern, and returns how many of them were filled.
   Arguments:
   1. `cistern`: the cistern
   2. `lamps`: the measures of oil that each lamp needs
-/
def fillLamps (cistern : Cistern) (lamps : List Nat) : IO Nat :=
  sorry --remove this line and implement the function

/-- Builds a tally: an action that counts how often it has run. -/
def newTally : IO (IO Nat) :=
  sorry --remove this line and implement the function

end OilCistern
