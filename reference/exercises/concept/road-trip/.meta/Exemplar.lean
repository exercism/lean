namespace RoadTrip

def fuelNeeded (km : Nat) (litresPer100Km : Float) : Float :=
  km.toFloat * litresPer100Km / 100

def fuelCost (km : Nat) (litresPer100Km pricePerLitre : Float) : Float :=
  fuelNeeded km litresPer100Km * pricePerLitre

def travelHours (km : Nat) (speed : Float) : Float :=
  km.toFloat / speed

def refuelStops (km : Nat) (tankLitres litresPer100Km : Float) : Nat :=
  let rangeKm := tankLitres / litresPer100Km * 100
  let tanks := (km.toFloat / rangeKm).ceil.toUInt64.toNat
  tanks - 1

end RoadTrip
