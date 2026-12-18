namespace SteamLaunch

/-- Returns the sacks of coal needed for a trip.
   Arguments:
   1. `km`: the distance in kilometers
   2. `sacksPer100Km`: the launch's coal use
-/
def coalNeeded (km : Nat) (sacksPer100Km : Float) : Float :=
  sorry --remove this line and implement the function

/-- Returns the cost of the coal for a trip.
   Arguments:
   1. `km`: the distance in kilometers
   2. `sacksPer100Km`: the launch's coal use
   3. `pricePerSack`: the price of one sack of coal
-/
def coalCost (km : Nat) (sacksPer100Km pricePerSack : Float) : Float :=
  sorry --remove this line and implement the function

/-- Returns the hours under way for a trip.
   Arguments:
   1. `km`: the distance in kilometers
   2. `speed`: the average speed in kilometers per hour
-/
def travelHours (km : Nat) (speed : Float) : Float :=
  sorry --remove this line and implement the function

/-- Returns how many times the bunker has to be filled up during the trip.
   Arguments:
   1. `km`: the distance in kilometers
   2. `bunkerSacks`: the size of the coal bunker in sacks
   3. `sacksPer100Km`: the launch's coal use
-/
def coalingStops (km : Nat) (bunkerSacks sacksPer100Km : Float) : Nat :=
  sorry --remove this line and implement the function

end SteamLaunch
