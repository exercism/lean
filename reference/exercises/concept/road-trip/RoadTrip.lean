namespace RoadTrip

/- Returns the litres of fuel needed for a trip.
   Arguments:
   1. `km`: the distance in kilometres
   2. `litresPer100Km`: the car's fuel use
-/
def fuelNeeded (km : Nat) (litresPer100Km : Float) : Float :=
  sorry -- replace `sorry` with your implementation

/- Returns the cost of the fuel for a trip.
   Arguments:
   1. `km`: the distance in kilometres
   2. `litresPer100Km`: the car's fuel use
   3. `pricePerLitre`: the price of one litre of fuel
-/
def fuelCost (km : Nat) (litresPer100Km pricePerLitre : Float) : Float :=
  sorry -- replace `sorry` with your implementation

/- Returns the hours of driving for a trip.
   Arguments:
   1. `km`: the distance in kilometres
   2. `speed`: the average speed in kilometres per hour
-/
def travelHours (km : Nat) (speed : Float) : Float :=
  sorry -- replace `sorry` with your implementation

/- Returns how many times the tank has to be filled up during the trip.
   Arguments:
   1. `km`: the distance in kilometres
   2. `tankLitres`: the size of the tank in litres
   3. `litresPer100Km`: the car's fuel use
-/
def refuelStops (km : Nat) (tankLitres litresPer100Km : Float) : Nat :=
  sorry -- replace `sorry` with your implementation

end RoadTrip
