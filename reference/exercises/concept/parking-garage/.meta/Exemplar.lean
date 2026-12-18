namespace ParkingGarage

def isLongStay (hours : Nat) : Bool :=
  hours > 3

def hourlyRate (hours : Nat) : Nat :=
  if hours <= 2 then 4
  else if hours <= 5 then 3
  else 2

def fee (hours : Nat) (isWeekend : Bool) : Nat :=
  hours * hourlyRate hours + (if isWeekend then 5 else 0)

def cappedFee (hours : Nat) (isWeekend : Bool) : Nat :=
  if fee hours isWeekend > 20 then 20 else fee hours isWeekend

end ParkingGarage
