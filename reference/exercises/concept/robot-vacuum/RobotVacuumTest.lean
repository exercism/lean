import LeanTest
import RobotVacuum

open LeanTest

def robotVacuumTests : TestSuite :=
  (TestSuite.empty "RobotVacuum")
  |>.addTest "charging a half-full battery" (do
      return assertEqual ({ x := 0, y := 0, battery := 70 } : RobotVacuum.Robot) (RobotVacuum.Robot.charge ({ x := 0, y := 0, battery := 50 } : RobotVacuum.Robot))) (taskId := some 1)
  |>.addTest "charging does not go above 100" (do
      return assertEqual ({ x := 0, y := 0, battery := 100 } : RobotVacuum.Robot) (RobotVacuum.Robot.charge ({ x := 0, y := 0, battery := 90 } : RobotVacuum.Robot))) (taskId := some 1)
  |>.addTest "charging keeps the position" (do
      return assertEqual ({ x := -3, y := 7, battery := 20 } : RobotVacuum.Robot) (RobotVacuum.Robot.charge ({ x := -3, y := 7, battery := 0 } : RobotVacuum.Robot))) (taskId := some 1)
  |>.addTest "the opposite of north" (do
      return assertEqual (RobotVacuum.Direction.south) (RobotVacuum.Direction.opposite (RobotVacuum.Direction.north))) (taskId := some 2)
  |>.addTest "the opposite of south" (do
      return assertEqual (RobotVacuum.Direction.north) (RobotVacuum.Direction.opposite (RobotVacuum.Direction.south))) (taskId := some 2)
  |>.addTest "the opposite of east" (do
      return assertEqual (RobotVacuum.Direction.west) (RobotVacuum.Direction.opposite (RobotVacuum.Direction.east))) (taskId := some 2)
  |>.addTest "the opposite of west" (do
      return assertEqual (RobotVacuum.Direction.east) (RobotVacuum.Direction.opposite (RobotVacuum.Direction.west))) (taskId := some 2)
  |>.addTest "moving north" (do
      return assertEqual ({ x := 0, y := 1, battery := 45 } : RobotVacuum.Robot) (RobotVacuum.Robot.move ({ x := 0, y := 0, battery := 50 } : RobotVacuum.Robot) (RobotVacuum.Direction.north))) (taskId := some 3)
  |>.addTest "moving south" (do
      return assertEqual ({ x := 0, y := -1, battery := 45 } : RobotVacuum.Robot) (RobotVacuum.Robot.move ({ x := 0, y := 0, battery := 50 } : RobotVacuum.Robot) (RobotVacuum.Direction.south))) (taskId := some 3)
  |>.addTest "moving east" (do
      return assertEqual ({ x := 3, y := 2, battery := 0 } : RobotVacuum.Robot) (RobotVacuum.Robot.move ({ x := 2, y := 2, battery := 5 } : RobotVacuum.Robot) (RobotVacuum.Direction.east))) (taskId := some 3)
  |>.addTest "moving west" (do
      return assertEqual ({ x := 1, y := 2, battery := 15 } : RobotVacuum.Robot) (RobotVacuum.Robot.move ({ x := 2, y := 2, battery := 20 } : RobotVacuum.Robot) (RobotVacuum.Direction.west))) (taskId := some 3)
  |>.addTest "not moving with a low battery" (do
      return assertEqual ({ x := 0, y := 0, battery := 4 } : RobotVacuum.Robot) (RobotVacuum.Robot.move ({ x := 0, y := 0, battery := 4 } : RobotVacuum.Robot) (RobotVacuum.Direction.north))) (taskId := some 3)
  |>.addTest "cleaning around a spot" (do
      return assertEqual ({ x := 2, y := 3, battery := 30 } : RobotVacuum.Robot) (RobotVacuum.Robot.cleanSquare ({ x := 2, y := 3, battery := 50 } : RobotVacuum.Robot))) (taskId := some 4)
  |>.addTest "running out of battery halfway" (do
      return assertEqual ({ x := 3, y := 4, battery := 2 } : RobotVacuum.Robot) (RobotVacuum.Robot.cleanSquare ({ x := 2, y := 3, battery := 12 } : RobotVacuum.Robot))) (taskId := some 4)
  |>.addTest "an empty battery" (do
      return assertEqual ({ x := 0, y := 0, battery := 0 } : RobotVacuum.Robot) (RobotVacuum.Robot.cleanSquare ({ x := 0, y := 0, battery := 0 } : RobotVacuum.Robot))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [robotVacuumTests]
