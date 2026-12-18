namespace TrafficLights

inductive Light where
  | red
  | yellow
  | green
  deriving Repr, BEq

def next (light : Light) : Light :=
  match light with
  | .green => .yellow
  | .yellow => .red
  | .red => .green

def canGo (light : Light) (isEmergency : Bool) : Bool :=
  match light, isEmergency with
  | _, true => true
  | .green, false => true
  | _, false => false

def duration (light : Light) (isRushHour : Bool) : Nat :=
  match light, isRushHour with
  | .red, false => 30
  | .red, true => 20
  | .yellow, _ => 5
  | .green, false => 45
  | .green, true => 60

def cycleTime (isRushHour : Bool) : Nat :=
  duration .red isRushHour + duration .yellow isRushHour + duration .green isRushHour

end TrafficLights
