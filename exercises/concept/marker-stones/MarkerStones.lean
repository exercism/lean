import Std.Data.TreeMap
import Std.Data.TreeSet

namespace MarkerStones

open Std

/-- Returns the record with a stone added.
   Arguments:
   1. `stones`: the record of the stones
   2. `paces`: the distance of the stone from the camp, in paces
   3. `name`: the name carved on the stone
-/
def addStone (stones : TreeMap Nat String) (paces : Nat) (name : String) : TreeMap Nat String :=
  sorry --remove this line and implement the function

/-- Returns the route along `stones`, from the camp to the gate. -/
def route (stones : TreeMap Nat String) : String :=
  sorry --remove this line and implement the function

/-- Returns the stone that a runner passed last.
   Arguments:
   1. `stones`: the record of the stones
   2. `paces`: the distance of the runner from the camp, in paces
-/
def lastPassed (stones : TreeMap Nat String) (paces : Nat) : String :=
  sorry --remove this line and implement the function

/-- Returns the longest distance between two neighboring stones of `stones`, in paces. -/
def longestStretch (stones : TreeMap Nat String) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the names carved on `stones`, each of them once, in alphabetical order. -/
def carvedNames (stones : TreeMap Nat String) : List String :=
  sorry --remove this line and implement the function

end MarkerStones
