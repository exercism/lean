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

def sharedLoad (first second : Option Nat) : Option Nat :=
  (· + ·) <$> first <*> second

instance : Applicative Checked where
  pure value := .ok value
  seq checkedFunction checkedValue :=
    match checkedFunction, checkedValue () with
    | .ok f, .ok value => .ok (f value)
    | .ok _, .faults list => .faults list
    | .faults list, .ok _ => .faults list
    | .faults first, .faults second => .faults (first ++ second)

def checkManifest (rider : String) (load lamps : Nat) : Checked Manifest :=
  Manifest.mk <$> checkRider rider <*> checkLoad load <*> checkLamps lamps

def checkCrew (entries : List (String × Nat × Nat)) : Checked (List Manifest) :=
  entries.mapA (fun (rider, load, lamps) => checkManifest rider load lamps)

end HoistManifest
