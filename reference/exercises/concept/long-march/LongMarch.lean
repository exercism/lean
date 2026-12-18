namespace LongMarch

/-- Returns the total of the daily pace counts in `days`. -/
def totalPaces (days : List Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the highest daily pace count in `days`, or 0 for an empty list. -/
def bestDay (days : List Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns after how many days the total number of paces first reached the goal.
   Arguments:
   1. `days`: the daily pace counts
   2. `goal`: the total number of paces to reach
-/
def daysToGoal (days : List Nat) (goal : Nat) : Option Nat :=
  sorry --remove this line and implement the function

/-- Returns the number of days in the longest streak of good days.
   Arguments:
   1. `days`: the daily pace counts
   2. `goal`: the number of paces that makes a good day
-/
def longestStreak (days : List Nat) (goal : Nat) : Nat :=
  sorry --remove this line and implement the function

end LongMarch
