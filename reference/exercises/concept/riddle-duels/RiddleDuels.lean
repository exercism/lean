import Std.Data.HashMap

namespace RiddleDuels

open Std

/-- Returns the tally with a duelist added.
   Arguments:
   1. `tally`: the tally of the duels
   2. `name`: the name of the duelist
-/
def addDuelist (tally : HashMap String Nat) (name : String) : HashMap String Nat :=
  sorry --remove this line and implement the function

/-- Returns the line that is read out for a duelist.
   Arguments:
   1. `tally`: the tally of the duels
   2. `name`: the name of the duelist
-/
def tallyLine (tally : HashMap String Nat) (name : String) : String :=
  sorry --remove this line and implement the function

/-- Returns the tally with the points of a duel added.
   Arguments:
   1. `tally`: the tally of the duels
   2. `challenger`: the name of the challenger
   3. `defender`: the name of the defender
   4. `challengerRiddles`: the number of riddles that the challenger solved
   5. `defenderRiddles`: the number of riddles that the defender solved
-/
def recordDuel (tally : HashMap String Nat) (challenger defender : String) (challengerRiddles defenderRiddles : Nat) : HashMap String Nat :=
  sorry --remove this line and implement the function

/-- Returns the total number of points of all duelists on `tally`. -/
def totalPoints (tally : HashMap String Nat) : Nat :=
  sorry --remove this line and implement the function

end RiddleDuels
