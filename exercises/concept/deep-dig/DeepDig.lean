namespace DeepDig

/-- Returns the number of feet cleared in the first seven days of `log`. -/
def firstWeekDug (log : List Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns after how many days the winch lifts the slab.
   Arguments:
   1. `start`: the weight that the winch lifts today
   2. `increase`: how much more the winch lifts each day
   3. `goal`: the weight of the slab
-/
def daysToLift (start increase goal : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the number of the first good day, if there is one.
   Arguments:
   1. `log`: the feet cleared each day
   2. `threshold`: the number of feet that makes a good day
-/
def firstGoodDay (log : List Nat) (threshold : Nat) : Option Nat :=
  sorry --remove this line and implement the function

/-- Returns the number of feet to clear in each shift.
   Arguments:
   1. `start`: the number of feet to clear in the first shift
   2. `shifts`: the number of shifts to plan
-/
def digPlan (start shifts : Nat) : List Nat :=
  sorry --remove this line and implement the function

end DeepDig
