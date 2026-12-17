import LeanTest
import LensGrinder

open LeanTest

def lensGrinderTests : TestSuite :=
  (TestSuite.empty "LensGrinder")
  |>.addTest "polishing and tinting a blank" (do
      return assertEqual 70 (LensGrinder.polishAndTint 4)) (taskId := some 1)
  |>.addTest "polishing and tinting blank zero" (do
      return assertEqual 30 (LensGrinder.polishAndTint 0)) (taskId := some 1)
  |>.addTest "polishing and tinting a clearer blank" (do
      return assertEqual 200 (LensGrinder.polishAndTint 17)) (taskId := some 1)
  |>.addTest "the full bench on a blank" (do
      return assertEqual 111 (LensGrinder.fullBench 4)) (taskId := some 2)
  |>.addTest "the full bench on blank zero" (do
      return assertEqual 31 (LensGrinder.fullBench 0)) (taskId := some 2)
  |>.addTest "the full bench on a clearer blank" (do
      return assertEqual 271 (LensGrinder.fullBench 12)) (taskId := some 2)
  |>.addTest "an extra step that adds" (do
      return assertEqual 116 (LensGrinder.customBench (· + 5) 4)) (taskId := some 3)
  |>.addTest "an extra step that doubles" (do
      return assertEqual 61 (LensGrinder.customBench (· * 2) 0)) (taskId := some 3)
  |>.addTest "an extra step that does nothing" (do
      return assertEqual 111 (LensGrinder.customBench (fun p => p) 4)) (taskId := some 3)
  |>.addTest "a lens that shows the ink" (do
      return assertEqual true (LensGrinder.showsInk 4)) (taskId := some 4)
  |>.addTest "a lens that does not show the ink" (do
      return assertEqual false (LensGrinder.showsInk 5)) (taskId := some 4)
  |>.addTest "blank zero does not show the ink" (do
      return assertEqual false (LensGrinder.showsInk 0)) (taskId := some 4)
  |>.addTest "another lens that shows the ink" (do
      return assertEqual true (LensGrinder.showsInk 1)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [lensGrinderTests]
