namespace WeeklyPlanner

/-- Returns the name of the day `d`. -/
def dayName (d : Fin 7) : String :=
  sorry --remove this line and implement the function

/-- Returns the day after `d`. -/
def nextDay (d : Fin 7) : Fin 7 :=
  sorry --remove this line and implement the function

/-- Returns the plan with a task added.
   Arguments:
   1. `plan`: the tasks of each day
   2. `d`: the day
   3. `task`: the task to add
-/
def addTask (plan : Vector (List String) 7) (d : Fin 7) (task : String) : Vector (List String) 7 :=
  sorry --remove this line and implement the function

/-- Returns the day with number `n`, if there is such a day. -/
def toDay (n : Nat) : Option (Fin 7) :=
  sorry --remove this line and implement the function

end WeeklyPlanner
