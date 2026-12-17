import LeanTest
import RiddleDuels

open LeanTest

def riddleDuelsTests : TestSuite :=
  (TestSuite.empty "RiddleDuels")
  |>.addTest "a duelist on an empty tally" (do
      return assertEqual (Std.HashMap.ofList [("Sefa", 0)]) (RiddleDuels.addDuelist (({} : Std.HashMap String Nat)) "Sefa")) (taskId := some 1)
  |>.addTest "a duelist already on the tally keeps their points" (do
      return assertEqual (Std.HashMap.ofList [("Sefa", 6)]) (RiddleDuels.addDuelist (Std.HashMap.ofList [("Sefa", 6)]) "Sefa")) (taskId := some 1)
  |>.addTest "a new duelist next to others" (do
      return assertEqual (Std.HashMap.ofList [("Sefa", 6), ("Varro", 1), ("Tobin", 0)]) (RiddleDuels.addDuelist (Std.HashMap.ofList [("Sefa", 6), ("Varro", 1)]) "Tobin")) (taskId := some 1)
  |>.addTest "a duelist on the tally" (do
      return assertEqual "Sefa: 6" (RiddleDuels.tallyLine (Std.HashMap.ofList [("Sefa", 6)]) "Sefa")) (taskId := some 2)
  |>.addTest "a duelist who has not dueled" (do
      return assertEqual "Varro: no duels" (RiddleDuels.tallyLine (Std.HashMap.ofList [("Sefa", 6)]) "Varro")) (taskId := some 2)
  |>.addTest "a duelist with no points" (do
      return assertEqual "Tobin: 0" (RiddleDuels.tallyLine (Std.HashMap.ofList [("Sefa", 6), ("Tobin", 0)]) "Tobin")) (taskId := some 2)
  |>.addTest "the challenger wins" (do
      return assertEqual (Std.HashMap.ofList [("Sefa", 9), ("Varro", 1)]) (RiddleDuels.recordDuel (Std.HashMap.ofList [("Sefa", 6), ("Varro", 1)]) "Sefa" "Varro" 2 1)) (taskId := some 3)
  |>.addTest "a draw" (do
      return assertEqual (Std.HashMap.ofList [("Sefa", 7), ("Varro", 2)]) (RiddleDuels.recordDuel (Std.HashMap.ofList [("Sefa", 6), ("Varro", 1)]) "Sefa" "Varro" 0 0)) (taskId := some 3)
  |>.addTest "the defender wins" (do
      return assertEqual (Std.HashMap.ofList [("Sefa", 6), ("Varro", 4)]) (RiddleDuels.recordDuel (Std.HashMap.ofList [("Sefa", 6), ("Varro", 1)]) "Sefa" "Varro" 1 4)) (taskId := some 3)
  |>.addTest "new duelists are added" (do
      return assertEqual (Std.HashMap.ofList [("Sefa", 3), ("Varro", 0)]) (RiddleDuels.recordDuel (({} : Std.HashMap String Nat)) "Sefa" "Varro" 3 0)) (taskId := some 3)
  |>.addTest "other duelists are unchanged" (do
      return assertEqual (Std.HashMap.ofList [("Sefa", 6), ("Varro", 2), ("Tobin", 5)]) (RiddleDuels.recordDuel (Std.HashMap.ofList [("Sefa", 6), ("Varro", 1), ("Tobin", 4)]) "Varro" "Tobin" 2 2)) (taskId := some 3)
  |>.addTest "two duelists" (do
      return assertEqual 7 (RiddleDuels.totalPoints (Std.HashMap.ofList [("Sefa", 6), ("Varro", 1)]))) (taskId := some 4)
  |>.addTest "an empty tally" (do
      return assertEqual 0 (RiddleDuels.totalPoints (({} : Std.HashMap String Nat)))) (taskId := some 4)
  |>.addTest "duelists with no points" (do
      return assertEqual 4 (RiddleDuels.totalPoints (Std.HashMap.ofList [("Sefa", 0), ("Varro", 0), ("Tobin", 4)]))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [riddleDuelsTests]
