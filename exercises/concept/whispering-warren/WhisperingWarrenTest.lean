import LeanTest
import WhisperingWarren

open LeanTest

def whisperingWarrenTests : TestSuite :=
  (TestSuite.empty "WhisperingWarren")
  |>.addTest "a chamber keeps its name" (do
      return assertEqual "Nook" (match (.mk "Nook" [] : WhisperingWarren.Chamber) with | .mk name _ => name)) (taskId := some 1)
  |>.addTest "a chamber keeps its exits" (do
      return assertEqual 2 (match (.mk "Hub" [.mk 30 (.mk "Nook" []), .mk 12 (.mk "Vent" [])] : WhisperingWarren.Chamber) with | .mk _ exits => exits.length)) (taskId := some 1)
  |>.addTest "a passage keeps its length" (do
      return assertEqual 30 (match (.mk 30 (.mk "Nook" []) : WhisperingWarren.Passage) with | .mk paces _ => paces)) (taskId := some 1)
  |>.addTest "a call of strength three" (do
      return assertEqual ["Ho!", "ho", "Ho!"] (WhisperingWarren.call 3)) (taskId := some 2)
  |>.addTest "an echo of strength two" (do
      return assertEqual ["ho", "Ho!"] (WhisperingWarren.echo 2)) (taskId := some 2)
  |>.addTest "a call that is not heard" (do
      return assertEqual ([] : List String) (WhisperingWarren.call 0)) (taskId := some 2)
  |>.addTest "an echo that is not heard" (do
      return assertEqual ([] : List String) (WhisperingWarren.echo 0)) (taskId := some 2)
  |>.addTest "a call of strength one" (do
      return assertEqual ["Ho!"] (WhisperingWarren.call 1)) (taskId := some 2)
  |>.addTest "an echo of strength five" (do
      return assertEqual ["ho", "Ho!", "ho", "Ho!", "ho"] (WhisperingWarren.echo 5)) (taskId := some 2)
  |>.addTest "the whole warren" (do
      return assertEqual 5 (WhisperingWarren.chamberCount (.mk "Hub" [.mk 30 (.mk "Nook" []), .mk 12 (.mk "Gallery" [.mk 40 (.mk "Sump" []), .mk 5 (.mk "Vent" [])])] : WhisperingWarren.Chamber))) (taskId := some 3)
  |>.addTest "a single chamber" (do
      return assertEqual 1 (WhisperingWarren.chamberCount (.mk "Nook" [] : WhisperingWarren.Chamber))) (taskId := some 3)
  |>.addTest "chambers in a row" (do
      return assertEqual 4 (WhisperingWarren.chamberCount (.mk "A" [.mk 1 (.mk "B" [.mk 2 (.mk "C" [.mk 3 (.mk "D" [])])])] : WhisperingWarren.Chamber))) (taskId := some 3)
  |>.addTest "a chamber with four exits" (do
      return assertEqual 5 (WhisperingWarren.chamberCount (.mk "Well" [.mk 7 (.mk "North" []), .mk 9 (.mk "East" []), .mk 9 (.mk "South" []), .mk 2 (.mk "West" [])] : WhisperingWarren.Chamber))) (taskId := some 3)
  |>.addTest "the farthest chamber of the warren" (do
      return assertEqual 52 (WhisperingWarren.farthest (.mk "Hub" [.mk 30 (.mk "Nook" []), .mk 12 (.mk "Gallery" [.mk 40 (.mk "Sump" []), .mk 5 (.mk "Vent" [])])] : WhisperingWarren.Chamber))) (taskId := some 4)
  |>.addTest "a chamber without exits" (do
      return assertEqual 0 (WhisperingWarren.farthest (.mk "Nook" [] : WhisperingWarren.Chamber))) (taskId := some 4)
  |>.addTest "a way through a row of chambers" (do
      return assertEqual 6 (WhisperingWarren.farthest (.mk "A" [.mk 1 (.mk "B" [.mk 2 (.mk "C" [.mk 3 (.mk "D" [])])])] : WhisperingWarren.Chamber))) (taskId := some 4)
  |>.addTest "the longest of four exits" (do
      return assertEqual 9 (WhisperingWarren.farthest (.mk "Well" [.mk 7 (.mk "North" []), .mk 9 (.mk "East" []), .mk 9 (.mk "South" []), .mk 2 (.mk "West" [])] : WhisperingWarren.Chamber))) (taskId := some 4)
  |>.addTest "a short passage that leads far" (do
      return assertEqual 65 (WhisperingWarren.farthest (.mk "Top" [.mk 50 (.mk "Shelf" []), .mk 10 (.mk "Stair" [.mk 10 (.mk "Landing" [.mk 45 (.mk "Pool" [])])])] : WhisperingWarren.Chamber))) (taskId := some 4)
  |>.addTest "the dead ends of the warren" (do
      return assertEqual ["Nook", "Sump", "Vent"] (WhisperingWarren.deadEnds (.mk "Hub" [.mk 30 (.mk "Nook" []), .mk 12 (.mk "Gallery" [.mk 40 (.mk "Sump" []), .mk 5 (.mk "Vent" [])])] : WhisperingWarren.Chamber))) (taskId := some 5)
  |>.addTest "a chamber that is a dead end" (do
      return assertEqual ["Nook"] (WhisperingWarren.deadEnds (.mk "Nook" [] : WhisperingWarren.Chamber))) (taskId := some 5)
  |>.addTest "one dead end behind a row of chambers" (do
      return assertEqual ["D"] (WhisperingWarren.deadEnds (.mk "A" [.mk 1 (.mk "B" [.mk 2 (.mk "C" [.mk 3 (.mk "D" [])])])] : WhisperingWarren.Chamber))) (taskId := some 5)
  |>.addTest "four dead ends in the order of the exits" (do
      return assertEqual ["North", "East", "South", "West"] (WhisperingWarren.deadEnds (.mk "Well" [.mk 7 (.mk "North" []), .mk 9 (.mk "East" []), .mk 9 (.mk "South" []), .mk 2 (.mk "West" [])] : WhisperingWarren.Chamber))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [whisperingWarrenTests]
