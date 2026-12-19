namespace SteamLaunch

def coalNeeded (km : Nat) (sacksPer100Km : Float) : Float :=
  km.toFloat * sacksPer100Km / 100

def coalCost (km : Nat) (sacksPer100Km pricePerSack : Float) : Float :=
  coalNeeded km sacksPer100Km * pricePerSack

def travelHours (km : Nat) (speed : Float) : Float :=
  km.toFloat / speed

def coalingStops (km : Nat) (bunkerSacks sacksPer100Km : Float) : Nat :=
  let rangeKm := bunkerSacks / sacksPer100Km * 100
  let tanks := (km.toFloat / rangeKm).ceil.toUInt64.toNat
  tanks - 1

end SteamLaunch
