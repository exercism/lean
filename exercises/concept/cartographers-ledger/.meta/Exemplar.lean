namespace CartographersLedger

def mapPrice : Nat := 50

def takings (mapsSold : Nat) : Nat :=
  mapsSold * mapPrice

def balance (mapsSold expenses : Nat) : Nat :=
  takings mapsSold - expenses

end CartographersLedger
