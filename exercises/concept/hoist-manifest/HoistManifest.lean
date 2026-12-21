namespace HoistManifest

inductive Checked (α : Type) where
  | ok (value : α)
  | faults (list : List String)
  deriving Repr, BEq

structure Manifest where
  rider : String
  load : Nat
  lamps : Nat
  deriving Repr, BEq

/-- Checks the name of a rider. -/
def checkRider (rider : String) : Checked String :=
  if rider.isEmpty then .faults ["no rider"] else .ok rider

/-- Checks a load, in stone. -/
def checkLoad (load : Nat) : Checked Nat :=
  if load > 300 then .faults [s!"{load} stone is too heavy"] else .ok load

/-- Checks a number of lamps. -/
def checkLamps (lamps : Nat) : Checked Nat :=
  if lamps == 0 then .faults ["no lamp"] else .ok lamps

/-- Returns the load of two riders together, if both loads are known.
   Arguments:
   1. `first`: the load of the first rider, if it is known
   2. `second`: the load of the second rider, if it is known
-/
def sharedLoad (first second : Option Nat) : Option Nat :=
  sorry --remove this line and implement the function

instance : Applicative Checked where
  pure value :=
    sorry --remove this line and implement the method
  seq checkedFunction checkedValue :=
    sorry --remove this line and implement the method

/-- Returns the manifest of a ride, or every fault in it.
   Arguments:
   1. `rider`: the name of the rider
   2. `load`: the load, in stone
   3. `lamps`: the number of lamps
-/
def checkManifest (rider : String) (load lamps : Nat) : Checked Manifest :=
  sorry --remove this line and implement the function

/-- Returns the manifests of all `entries`, or every fault in them. -/
def checkCrew (entries : List (String × Nat × Nat)) : Checked (List Manifest) :=
  sorry --remove this line and implement the function

end HoistManifest
