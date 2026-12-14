import LeanTest
import WeeklyPlanner

open LeanTest

def weeklyPlannerTests : TestSuite :=
  (TestSuite.empty "WeeklyPlanner")
  |>.addTest "Monday" (do
      return assertEqual "Monday" (WeeklyPlanner.dayName 0)) (taskId := some 1)
  |>.addTest "Sunday" (do
      return assertEqual "Sunday" (WeeklyPlanner.dayName 6)) (taskId := some 1)
  |>.addTest "Thursday" (do
      return assertEqual "Thursday" (WeeklyPlanner.dayName 3)) (taskId := some 1)
  |>.addTest "a weekday" (do
      return assertEqual ((3 : Fin 7)) (WeeklyPlanner.nextDay 2)) (taskId := some 2)
  |>.addTest "after Sunday comes Monday" (do
      return assertEqual ((0 : Fin 7)) (WeeklyPlanner.nextDay 6)) (taskId := some 2)
  |>.addTest "Saturday" (do
      return assertEqual ((6 : Fin 7)) (WeeklyPlanner.nextDay 5)) (taskId := some 2)
  |>.addTest "a second task" (do
      return assertEqual ((#v[[], ["gym", "read"], [], [], [], [], []] : Vector (List String) 7)) (WeeklyPlanner.addTask (#v[[], ["gym"], [], [], [], [], []] : Vector (List String) 7) 1 "read")) (taskId := some 3)
  |>.addTest "a task on Sunday" (do
      return assertEqual ((#v[[], [], [], [], [], [], ["rest"]] : Vector (List String) 7)) (WeeklyPlanner.addTask (#v[[], [], [], [], [], [], []] : Vector (List String) 7) 6 "rest")) (taskId := some 3)
  |>.addTest "other days are unchanged" (do
      return assertEqual ((#v[["work", "call mum"], [], ["swim"], [], [], [], []] : Vector (List String) 7)) (WeeklyPlanner.addTask (#v[["work"], [], ["swim"], [], [], [], []] : Vector (List String) 7) 0 "call mum")) (taskId := some 3)
  |>.addTest "a valid day" (do
      return assertEqual (some ["gym"]) (WeeklyPlanner.tasksOn (#v[[], ["gym"], [], [], [], [], []] : Vector (List String) 7) 1)) (taskId := some 4)
  |>.addTest "no such day" (do
      return assertEqual ((none : Option (List String))) (WeeklyPlanner.tasksOn (#v[[], ["gym"], [], [], [], [], []] : Vector (List String) 7) 9)) (taskId := some 4)
  |>.addTest "the last day" (do
      return assertEqual (some ["rest"]) (WeeklyPlanner.tasksOn (#v[[], [], [], [], [], [], ["rest"]] : Vector (List String) 7) 6)) (taskId := some 4)
  |>.addTest "just past the last day" (do
      return assertEqual ((none : Option (List String))) (WeeklyPlanner.tasksOn (#v[[], [], [], [], [], [], ["rest"]] : Vector (List String) 7) 7)) (taskId := some 4)
  |>.addTest "an empty day" (do
      return assertEqual (some ([] : List String)) (WeeklyPlanner.tasksOn (#v[[], ["gym"], [], [], [], [], []] : Vector (List String) 7) 0)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [weeklyPlannerTests]
