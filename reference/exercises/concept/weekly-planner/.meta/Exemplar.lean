namespace WeeklyPlanner

def dayNames : Vector String 7 :=
  #v["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]

def dayName (d : Fin 7) : String :=
  dayNames[d]

def nextDay (d : Fin 7) : Fin 7 :=
  d + 1

def addTask (plan : Vector (List String) 7) (d : Fin 7) (task : String) : Vector (List String) 7 :=
  plan.set d (plan[d] ++ [task])

def toDay (n : Nat) : Option (Fin 7) :=
  if h : n < 7 then some ⟨n, h⟩ else none

end WeeklyPlanner
