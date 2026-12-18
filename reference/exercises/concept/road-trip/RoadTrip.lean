namespace RoadTrip

/-- Returns the liters of fuel needed for a trip.
   Arguments:
   1. `km`: the distance in kilometers
   2. `litersPer100Km`: the car's fuel use
-/
def fuelNeeded (km : Nat) (litersPer100Km : Float) : Float :=
  sorry --remove this line and implement the function

/-- Returns the cost of the fuel for a trip.
   Arguments:
   1. `km`: the distance in kilometers
   2. `litersPer100Km`: the car's fuel use
   3. `pricePerLiter`: the price of one liter of fuel
-/
def fuelCost (km : Nat) (litersPer100Km pricePerLiter : Float) : Float :=
  sorry --remove this line and implement the function

/-- Returns the hours of driving for a trip.
   Arguments:
   1. `km`: the distance in kilometers
   2. `speed`: the average speed in kilometers per hour
-/
def travelHours (km : Nat) (speed : Float) : Float :=
  sorry --remove this line and implement the function

/-- Returns how many times the tank has to be filled up during the trip.
   Arguments:
   1. `km`: the distance in kilometers
   2. `tankLiters`: the size of the tank in liters
   3. `litersPer100Km`: the car's fuel use
-/
def refuelStops (km : Nat) (tankLiters litersPer100Km : Float) : Nat :=
  sorry --remove this line and implement the function

end RoadTrip
