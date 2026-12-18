namespace TideGate

inductive Lantern where
  | red
  | amber
  | green
  deriving Repr, BEq

def next (lantern : Lantern) : Lantern :=
  match lantern with
  | .green => .amber
  | .amber => .red
  | .red => .green

def canPass (lantern : Lantern) (hasToken : Bool) : Bool :=
  match lantern, hasToken with
  | _, true => true
  | .green, false => true
  | _, false => false

def duration (lantern : Lantern) (isStorm : Bool) : Nat :=
  match lantern, isStorm with
  | .red, false => 30
  | .red, true => 20
  | .amber, _ => 5
  | .green, false => 45
  | .green, true => 60

def cycleTime (isStorm : Bool) : Nat :=
  duration .red isStorm + duration .amber isStorm + duration .green isStorm

end TideGate
