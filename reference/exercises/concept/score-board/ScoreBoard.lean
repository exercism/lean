import Std.Data.HashMap

namespace ScoreBoard

open Std

/-- Returns the board with a team added.
   Arguments:
   1. `board`: the score board
   2. `name`: the name of the team
-/
def addTeam (board : HashMap String Nat) (name : String) : HashMap String Nat :=
  sorry --remove this line and implement the function

/-- Returns the line for a team on the screen.
   Arguments:
   1. `board`: the score board
   2. `name`: the name of the team
-/
def scoreLine (board : HashMap String Nat) (name : String) : String :=
  sorry --remove this line and implement the function

/-- Returns the board with the points of a match added.
   Arguments:
   1. `board`: the score board
   2. `home`: the name of the home team
   3. `away`: the name of the away team
   4. `homeGoals`: the goals of the home team
   5. `awayGoals`: the goals of the away team
-/
def recordMatch (board : HashMap String Nat) (home away : String) (homeGoals awayGoals : Nat) : HashMap String Nat :=
  sorry --remove this line and implement the function

/-- Returns the total number of points of all teams on `board`. -/
def totalPoints (board : HashMap String Nat) : Nat :=
  sorry --remove this line and implement the function

end ScoreBoard
