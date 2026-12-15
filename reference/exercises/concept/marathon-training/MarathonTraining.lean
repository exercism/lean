namespace MarathonTraining

/-- Returns the distance run in the first seven days of `runs`. -/
def firstWeekDistance (runs : List Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns how many weeks it takes until the long run reaches the goal.
   Arguments:
   1. `start`: the distance of this week's long run
   2. `increase`: how many kilometers the long run grows each week
   3. `goal`: the goal distance
-/
def weeksToGoal (start increase goal : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the number of the first day with a long run, if there is one.
   Arguments:
   1. `runs`: the daily distances
   2. `threshold`: the distance that counts as a long run
-/
def firstLongRun (runs : List Nat) (threshold : Nat) : Option Nat :=
  sorry --remove this line and implement the function

/-- Returns the distances of the long runs, one per week.
   Arguments:
   1. `start`: the distance of the first week's long run
   2. `weeks`: the number of weeks to plan
-/
def trainingPlan (start weeks : Nat) : List Nat :=
  sorry --remove this line and implement the function

end MarathonTraining
