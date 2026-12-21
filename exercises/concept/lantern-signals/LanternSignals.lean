namespace LanternSignals

/-- Lights a lantern of the ring.
   Arguments:
   1. `ring`: the state of the ring
   2. `lantern`: the lantern to light
-/
def light (ring : BitVec 7) (lantern : Fin 7) : BitVec 7 :=
  sorry --remove this line and implement the function

/-- Counts the lanterns that are lit in a ring of any width. -/
def countLit {w : Nat} (ring : BitVec w) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the smallest number of lanterns by which the lights of `ring` have to move on to give `target`.
   Arguments:
   1. `ring`: the state of the ring
   2. `target`: the state to reach
-/
def turnsUntil (ring target : BitVec 7) : Option Nat :=
  sorry --remove this line and implement the function

/-- Splits a state of the ring into the lanterns of the day and the lanterns of the night. -/
def dayAndNight (ring : BitVec 7) : BitVec 3 × BitVec 4 :=
  sorry --remove this line and implement the function

/-- Returns the state of the ring after the stroke of the hour. -/
def nextHour (ring : BitVec 7) : BitVec 7 :=
  sorry --remove this line and implement the function

end LanternSignals
