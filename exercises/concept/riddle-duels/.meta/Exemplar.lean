import Std.Data.HashMap

namespace RiddleDuels

open Std

def addDuelist (tally : HashMap String Nat) (name : String) : HashMap String Nat :=
  if tally.contains name then tally else tally.insert name 0

def tallyLine (tally : HashMap String Nat) (name : String) : String :=
  match tally[name]? with
  | some points => s!"{name}: {points}"
  | none => s!"{name}: no duels"

def addPoints (tally : HashMap String Nat) (name : String) (points : Nat) : HashMap String Nat :=
  tally.alter name (fun current => some (current.getD 0 + points))

def recordDuel (tally : HashMap String Nat) (challenger defender : String) (challengerRiddles defenderRiddles : Nat) : HashMap String Nat :=
  let (challengerPoints, defenderPoints) :=
    if challengerRiddles > defenderRiddles then (3, 0)
    else if challengerRiddles < defenderRiddles then (0, 3)
    else (1, 1)
  addPoints (addPoints tally challenger challengerPoints) defender defenderPoints

def totalPoints (tally : HashMap String Nat) : Nat :=
  tally.fold (fun total _ points => total + points) 0

end RiddleDuels
