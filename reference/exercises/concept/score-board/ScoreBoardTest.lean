import LeanTest
import ScoreBoard

open LeanTest

def scoreBoardTests : TestSuite :=
  (TestSuite.empty "ScoreBoard")
  |>.addTest "a team on an empty board" (do
      return assertEqual (Std.HashMap.ofList [("Owls", 0)]) (ScoreBoard.addPlayer (({} : Std.HashMap String Nat)) "Owls")) (taskId := some 1)
  |>.addTest "a team already on the board keeps its points" (do
      return assertEqual (Std.HashMap.ofList [("Owls", 6)]) (ScoreBoard.addPlayer (Std.HashMap.ofList [("Owls", 6)]) "Owls")) (taskId := some 1)
  |>.addTest "a new team next to others" (do
      return assertEqual (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1), ("Bears", 0)]) (ScoreBoard.addPlayer (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1)]) "Bears")) (taskId := some 1)
  |>.addTest "a team on the board" (do
      return assertEqual "Owls: 6" (ScoreBoard.scoreLine (Std.HashMap.ofList [("Owls", 6)]) "Owls")) (taskId := some 2)
  |>.addTest "a team that is not playing" (do
      return assertEqual "Foxes: not playing" (ScoreBoard.scoreLine (Std.HashMap.ofList [("Owls", 6)]) "Foxes")) (taskId := some 2)
  |>.addTest "a team with no points" (do
      return assertEqual "Bears: 0" (ScoreBoard.scoreLine (Std.HashMap.ofList [("Owls", 6), ("Bears", 0)]) "Bears")) (taskId := some 2)
  |>.addTest "a home win" (do
      return assertEqual (Std.HashMap.ofList [("Owls", 9), ("Foxes", 1)]) (ScoreBoard.recordMatch (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1)]) "Owls" "Foxes" 2 1)) (taskId := some 3)
  |>.addTest "a draw" (do
      return assertEqual (Std.HashMap.ofList [("Owls", 7), ("Foxes", 2)]) (ScoreBoard.recordMatch (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1)]) "Owls" "Foxes" 0 0)) (taskId := some 3)
  |>.addTest "an away win" (do
      return assertEqual (Std.HashMap.ofList [("Owls", 6), ("Foxes", 4)]) (ScoreBoard.recordMatch (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1)]) "Owls" "Foxes" 1 4)) (taskId := some 3)
  |>.addTest "new teams are added" (do
      return assertEqual (Std.HashMap.ofList [("Owls", 3), ("Foxes", 0)]) (ScoreBoard.recordMatch (({} : Std.HashMap String Nat)) "Owls" "Foxes" 3 0)) (taskId := some 3)
  |>.addTest "other teams are unchanged" (do
      return assertEqual (Std.HashMap.ofList [("Owls", 6), ("Foxes", 2), ("Bears", 5)]) (ScoreBoard.recordMatch (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1), ("Bears", 4)]) "Foxes" "Bears" 2 2)) (taskId := some 3)
  |>.addTest "two teams" (do
      return assertEqual 7 (ScoreBoard.totalPoints (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1)]))) (taskId := some 4)
  |>.addTest "an empty board" (do
      return assertEqual 0 (ScoreBoard.totalPoints (({} : Std.HashMap String Nat)))) (taskId := some 4)
  |>.addTest "teams with no points" (do
      return assertEqual 4 (ScoreBoard.totalPoints (Std.HashMap.ofList [("Owls", 0), ("Foxes", 0), ("Bears", 4)]))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [scoreBoardTests]
