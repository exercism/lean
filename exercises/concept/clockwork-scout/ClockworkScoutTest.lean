import LeanTest
import ClockworkScout

open LeanTest

def clockworkScoutTests : TestSuite :=
  (TestSuite.empty "ClockworkScout")
  |>.addTest "winding a half-wound spring" (do
      return assertEqual ({ x := 0, y := 0, spring := 70 } : ClockworkScout.Scout) (ClockworkScout.Scout.wind ({ x := 0, y := 0, spring := 50 } : ClockworkScout.Scout))) (taskId := some 1)
  |>.addTest "winding does not go above 100" (do
      return assertEqual ({ x := 0, y := 0, spring := 100 } : ClockworkScout.Scout) (ClockworkScout.Scout.wind ({ x := 0, y := 0, spring := 90 } : ClockworkScout.Scout))) (taskId := some 1)
  |>.addTest "winding keeps the position" (do
      return assertEqual ({ x := -3, y := 7, spring := 20 } : ClockworkScout.Scout) (ClockworkScout.Scout.wind ({ x := -3, y := 7, spring := 0 } : ClockworkScout.Scout))) (taskId := some 1)
  |>.addTest "the opposite of north" (do
      return assertEqual (ClockworkScout.Direction.south) (ClockworkScout.Direction.opposite (ClockworkScout.Direction.north))) (taskId := some 2)
  |>.addTest "the opposite of south" (do
      return assertEqual (ClockworkScout.Direction.north) (ClockworkScout.Direction.opposite (ClockworkScout.Direction.south))) (taskId := some 2)
  |>.addTest "the opposite of east" (do
      return assertEqual (ClockworkScout.Direction.west) (ClockworkScout.Direction.opposite (ClockworkScout.Direction.east))) (taskId := some 2)
  |>.addTest "the opposite of west" (do
      return assertEqual (ClockworkScout.Direction.east) (ClockworkScout.Direction.opposite (ClockworkScout.Direction.west))) (taskId := some 2)
  |>.addTest "moving north" (do
      return assertEqual ({ x := 0, y := 1, spring := 45 } : ClockworkScout.Scout) (ClockworkScout.Scout.move ({ x := 0, y := 0, spring := 50 } : ClockworkScout.Scout) (ClockworkScout.Direction.north))) (taskId := some 3)
  |>.addTest "moving south" (do
      return assertEqual ({ x := 0, y := -1, spring := 45 } : ClockworkScout.Scout) (ClockworkScout.Scout.move ({ x := 0, y := 0, spring := 50 } : ClockworkScout.Scout) (ClockworkScout.Direction.south))) (taskId := some 3)
  |>.addTest "moving east" (do
      return assertEqual ({ x := 3, y := 2, spring := 0 } : ClockworkScout.Scout) (ClockworkScout.Scout.move ({ x := 2, y := 2, spring := 5 } : ClockworkScout.Scout) (ClockworkScout.Direction.east))) (taskId := some 3)
  |>.addTest "moving west" (do
      return assertEqual ({ x := 1, y := 2, spring := 15 } : ClockworkScout.Scout) (ClockworkScout.Scout.move ({ x := 2, y := 2, spring := 20 } : ClockworkScout.Scout) (ClockworkScout.Direction.west))) (taskId := some 3)
  |>.addTest "not moving with a slack spring" (do
      return assertEqual ({ x := 0, y := 0, spring := 4 } : ClockworkScout.Scout) (ClockworkScout.Scout.move ({ x := 0, y := 0, spring := 4 } : ClockworkScout.Scout) (ClockworkScout.Direction.north))) (taskId := some 3)
  |>.addTest "circling a pillar" (do
      return assertEqual ({ x := 2, y := 3, spring := 30 } : ClockworkScout.Scout) (ClockworkScout.Scout.circlePillar ({ x := 2, y := 3, spring := 50 } : ClockworkScout.Scout))) (taskId := some 4)
  |>.addTest "running down halfway" (do
      return assertEqual ({ x := 3, y := 4, spring := 2 } : ClockworkScout.Scout) (ClockworkScout.Scout.circlePillar ({ x := 2, y := 3, spring := 12 } : ClockworkScout.Scout))) (taskId := some 4)
  |>.addTest "a spring that has run down" (do
      return assertEqual ({ x := 0, y := 0, spring := 0 } : ClockworkScout.Scout) (ClockworkScout.Scout.circlePillar ({ x := 0, y := 0, spring := 0 } : ClockworkScout.Scout))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [clockworkScoutTests]
