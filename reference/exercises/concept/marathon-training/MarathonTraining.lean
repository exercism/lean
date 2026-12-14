namespace MarathonTraining

/- Returns the largest number of days in a row with a run. -/
def longestStreak (runs : List Nat) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns how many weeks it takes until the long run reaches the goal.
   Arguments:
   1. `start`: the distance of this week's long run
   2. `increase`: how many kilometres the long run grows each week
   3. `goal`: the goal distance
-/
def weeksToGoal (start increase goal : Nat) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the number of the first day with a long run, if there is one.
   Arguments:
   1. `runs`: the daily distances
   2. `limit`: the distance that counts as a long run
-/
def firstLongRun (runs : List Nat) (limit : Nat) : Option Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the distances of the long runs, one per week.
   Arguments:
   1. `start`: the distance of the first week's long run
   2. `weeks`: the number of weeks to plan
-/
def trainingPlan (start weeks : Nat) : List Nat :=
  sorry -- replace `sorry` with your implementation

end MarathonTraining
