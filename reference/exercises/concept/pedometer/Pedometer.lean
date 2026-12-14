namespace Pedometer

/- Returns the total of the daily step counts in `days`. -/
def totalSteps (days : List Nat) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the highest daily step count in `days`, or 0 for an empty list. -/
def bestDay (days : List Nat) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns after how many days the total number of steps first reached the goal.
   Arguments:
   1. `days`: the daily step counts
   2. `goal`: the total number of steps to reach
-/
def daysToGoal (days : List Nat) (goal : Nat) : Option Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the number of days in the longest streak.
   Arguments:
   1. `days`: the daily step counts
   2. `goal`: the daily goal
-/
def longestStreak (days : List Nat) (goal : Nat) : Nat :=
  sorry -- replace `sorry` with your implementation

end Pedometer
