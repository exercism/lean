import Std.Data.HashMap

namespace ScoreBoard

open Std

def addPlayer (board : HashMap String Nat) (name : String) : HashMap String Nat :=
  if board.contains name then board else board.insert name 0

def scoreLine (board : HashMap String Nat) (name : String) : String :=
  match board[name]? with
  | some points => s!"{name}: {points}"
  | none => s!"{name}: not playing"

def addPoints (board : HashMap String Nat) (name : String) (points : Nat) : HashMap String Nat :=
  board.alter name (fun current => some (current.getD 0 + points))

def recordMatch (board : HashMap String Nat) (home away : String) (homeGoals awayGoals : Nat) : HashMap String Nat :=
  let (homePoints, awayPoints) :=
    if homeGoals > awayGoals then (3, 0)
    else if homeGoals < awayGoals then (0, 3)
    else (1, 1)
  addPoints (addPoints board home homePoints) away awayPoints

def totalPoints (board : HashMap String Nat) : Nat :=
  board.fold (fun total _ points => total + points) 0

end ScoreBoard
