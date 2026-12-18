namespace FreightTrain

structure Wagon where
  cargo : String
  tons : Nat
  hazardous : Bool
  deriving Repr, BEq

def wagonCount (train : List Wagon) : Nat :=
  match train with
  | [] => 0
  | _ :: rest => 1 + wagonCount rest

def totalWeight (train : List Wagon) : Nat :=
  match train with
  | [] => 0
  | wagon :: rest => wagon.tons + totalWeight rest

def hasHazard (train : List Wagon) : Bool :=
  match train with
  | [] => false
  | wagon :: rest => wagon.hazardous || hasHazard rest

def heaviest (train : List Wagon) : Option Nat :=
  match train with
  | [] => none
  | wagon :: rest =>
    match heaviest rest with
    | none => some wagon.tons
    | some tons => if wagon.tons > tons then some wagon.tons else some tons

def addWagons (count : Nat) (wagon : Wagon) (train : List Wagon) : List Wagon :=
  match count with
  | 0 => train
  | n + 1 => wagon :: addWagons n wagon train

end FreightTrain
