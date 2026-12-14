namespace WeeklyPlanner

/- Returns the name of the day `d`. -/
def dayName (d : Fin 7) : String :=
  sorry -- replace `sorry` with your implementation

/- Returns the day after `d`. -/
def nextDay (d : Fin 7) : Fin 7 :=
  sorry -- replace `sorry` with your implementation

/- Returns the plan with a task added.
   Arguments:
   1. `plan`: the tasks of each day
   2. `d`: the day
   3. `task`: the task to add
-/
def addTask (plan : Vector (List String) 7) (d : Fin 7) (task : String) : Vector (List String) 7 :=
  sorry -- replace `sorry` with your implementation

/- Returns the tasks of a day, if there is such a day.
   Arguments:
   1. `plan`: the tasks of each day
   2. `day`: the day number
-/
def tasksOn (plan : Vector (List String) 7) (day : Nat) : Option (List String) :=
  sorry -- replace `sorry` with your implementation

end WeeklyPlanner
