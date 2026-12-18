namespace FerryToll

def isLongCrossing (hours : Nat) : Bool :=
  hours > 3

def hourlyRate (hours : Nat) : Nat :=
  if hours <= 2 then 4
  else if hours <= 5 then 3
  else 2

def toll (hours : Nat) (atNight : Bool) : Nat :=
  hours * hourlyRate hours + (if atNight then 5 else 0)

def cappedToll (hours : Nat) (atNight : Bool) : Nat :=
  if toll hours atNight > 20 then 20 else toll hours atNight

end FerryToll
