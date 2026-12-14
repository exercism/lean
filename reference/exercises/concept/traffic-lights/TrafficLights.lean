namespace TrafficLights

-- Define the `Light` type here, with the constructors `red`, `yellow` and `green`.

/- Returns the colour that comes after `light`. -/
def next (light : Light) : Light :=
  sorry -- replace `sorry` with your implementation

/- Returns whether a vehicle can go.
   Arguments:
   1. `light`: the colour of the light
   2. `isEmergency`: whether the vehicle is an emergency vehicle
-/
def canGo (light : Light) (isEmergency : Bool) : Bool :=
  sorry -- replace `sorry` with your implementation

/- Returns how many seconds a colour stays on.
   Arguments:
   1. `light`: the colour of the light
   2. `isRushHour`: whether it is rush hour
-/
def duration (light : Light) (isRushHour : Bool) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns how many seconds a full cycle takes, depending on whether it is rush hour. -/
def cycleTime (isRushHour : Bool) : Nat :=
  sorry -- replace `sorry` with your implementation

end TrafficLights
