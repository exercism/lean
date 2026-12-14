namespace WeeklyPlanner

def dayNames : Vector String 7 :=
  #v["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]

def dayName (d : Fin 7) : String :=
  dayNames[d]

def nextDay (d : Fin 7) : Fin 7 :=
  d + 1

def addTask (plan : Vector (List String) 7) (d : Fin 7) (task : String) : Vector (List String) 7 :=
  plan.set d (plan[d] ++ [task])

def tasksOn (plan : Vector (List String) 7) (day : Nat) : Option (List String) :=
  if h : day < 7 then some plan[day] else none

end WeeklyPlanner
