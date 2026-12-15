namespace RoadTrip

def fuelNeeded (km : Nat) (litersPer100Km : Float) : Float :=
  km.toFloat * litersPer100Km / 100

def fuelCost (km : Nat) (litersPer100Km pricePerLiter : Float) : Float :=
  fuelNeeded km litersPer100Km * pricePerLiter

def travelHours (km : Nat) (speed : Float) : Float :=
  km.toFloat / speed

def refuelStops (km : Nat) (tankLiters litersPer100Km : Float) : Nat :=
  let rangeKm := tankLiters / litersPer100Km * 100
  let tanks := (km.toFloat / rangeKm).ceil.toUInt64.toNat
  tanks - 1

end RoadTrip
