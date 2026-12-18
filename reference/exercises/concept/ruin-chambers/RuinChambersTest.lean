import LeanTest
import RuinChambers

open LeanTest

def ruinChambersTests : TestSuite :=
  (TestSuite.empty "RuinChambers")
  |>.addTest "the three kinds of chamber" (do
      return assertEqual ([RuinChambers.Chamber.rectangle 3 4, RuinChambers.Chamber.square 3, RuinChambers.Chamber.lShape 5 2]) ([RuinChambers.Chamber.rectangle 3 4, RuinChambers.Chamber.square 3, RuinChambers.Chamber.lShape 5 2])) (taskId := some 1)
  |>.addTest "the area of a rectangle" (do
      return assertEqual 10 (RuinChambers.area (RuinChambers.Chamber.rectangle 2 5))) (taskId := some 2)
  |>.addTest "the area of a square" (do
      return assertEqual 9 (RuinChambers.area (RuinChambers.Chamber.square 3))) (taskId := some 2)
  |>.addTest "the area of an L-shape" (do
      return assertEqual 15 (RuinChambers.area (RuinChambers.Chamber.lShape 4 1))) (taskId := some 2)
  |>.addTest "the area of a thin L-shape" (do
      return assertEqual 9 (RuinChambers.area (RuinChambers.Chamber.lShape 5 4))) (taskId := some 2)
  |>.addTest "the walls of a rectangle" (do
      return assertEqual 14 (RuinChambers.wallLength (RuinChambers.Chamber.rectangle 2 5))) (taskId := some 3)
  |>.addTest "the walls of a square" (do
      return assertEqual 12 (RuinChambers.wallLength (RuinChambers.Chamber.square 3))) (taskId := some 3)
  |>.addTest "the walls of an L-shape" (do
      return assertEqual 16 (RuinChambers.wallLength (RuinChambers.Chamber.lShape 4 1))) (taskId := some 3)
  |>.addTest "rescaling a rectangle" (do
      return assertEqual (RuinChambers.Chamber.rectangle 4 10) (RuinChambers.rescale (RuinChambers.Chamber.rectangle 2 5) 2)) (taskId := some 4)
  |>.addTest "rescaling a square" (do
      return assertEqual (RuinChambers.Chamber.square 6) (RuinChambers.rescale (RuinChambers.Chamber.square 3) 2)) (taskId := some 4)
  |>.addTest "rescaling an L-shape" (do
      return assertEqual (RuinChambers.Chamber.lShape 12 3) (RuinChambers.rescale (RuinChambers.Chamber.lShape 4 1) 3)) (taskId := some 4)
  |>.addTest "a factor of 1 keeps the chamber" (do
      return assertEqual (RuinChambers.Chamber.rectangle 7 3) (RuinChambers.rescale (RuinChambers.Chamber.rectangle 7 3) 1)) (taskId := some 4)
  |>.addTest "the second chamber is larger" (do
      return assertEqual (RuinChambers.Chamber.rectangle 2 5) (RuinChambers.largerChamber (RuinChambers.Chamber.square 3) (RuinChambers.Chamber.rectangle 2 5))) (taskId := some 5)
  |>.addTest "equal areas give the first chamber" (do
      return assertEqual (RuinChambers.Chamber.square 4) (RuinChambers.largerChamber (RuinChambers.Chamber.square 4) (RuinChambers.Chamber.rectangle 2 8))) (taskId := some 5)
  |>.addTest "the first chamber is larger" (do
      return assertEqual (RuinChambers.Chamber.lShape 6 2) (RuinChambers.largerChamber (RuinChambers.Chamber.lShape 6 2) (RuinChambers.Chamber.square 5))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [ruinChambersTests]
