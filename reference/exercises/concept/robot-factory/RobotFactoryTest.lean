import LeanTest
import RobotFactory

open LeanTest

instance [BEq ε] [BEq α] : BEq (Except ε α) where
  beq
    | .ok a, .ok b => a == b
    | .error a, .error b => a == b
    | _, _ => false

def robotFactoryTests : TestSuite :=
  (TestSuite.empty "RobotFactory")
  |>.addTest "an arm" (do
      return assertEqual (((Except.ok () : Except String Unit), ({ heads := 1, arms := 1, wheels := 0 } : RobotFactory.Stock))) (Id.run ((RobotFactory.takePart .arm).run.run ({ heads := 1, arms := 2, wheels := 0 } : RobotFactory.Stock)))) (taskId := some 1)
  |>.addTest "no wheels left" (do
      return assertEqual (((Except.error "out of wheels" : Except String Unit), ({ heads := 1, arms := 2, wheels := 0 } : RobotFactory.Stock))) (Id.run ((RobotFactory.takePart .wheel).run.run ({ heads := 1, arms := 2, wheels := 0 } : RobotFactory.Stock)))) (taskId := some 1)
  |>.addTest "the last head" (do
      return assertEqual (((Except.ok () : Except String Unit), ({ heads := 0, arms := 0, wheels := 0 } : RobotFactory.Stock))) (Id.run ((RobotFactory.takePart .head).run.run ({ heads := 1, arms := 0, wheels := 0 } : RobotFactory.Stock)))) (taskId := some 1)
  |>.addTest "no heads left" (do
      return assertEqual (((Except.error "out of heads" : Except String Unit), ({ heads := 0, arms := 5, wheels := 5 } : RobotFactory.Stock))) (Id.run ((RobotFactory.takePart .head).run.run ({ heads := 0, arms := 5, wheels := 5 } : RobotFactory.Stock)))) (taskId := some 1)
  |>.addTest "no arms left" (do
      return assertEqual (((Except.error "out of arms" : Except String Unit), ({ heads := 3, arms := 0, wheels := 5 } : RobotFactory.Stock))) (Id.run ((RobotFactory.takePart .arm).run.run ({ heads := 3, arms := 0, wheels := 5 } : RobotFactory.Stock)))) (taskId := some 1)
  |>.addTest "a wheel" (do
      return assertEqual (((Except.ok () : Except String Unit), ({ heads := 0, arms := 0, wheels := 8 } : RobotFactory.Stock))) (Id.run ((RobotFactory.takePart .wheel).run.run ({ heads := 0, arms := 0, wheels := 9 } : RobotFactory.Stock)))) (taskId := some 1)
  |>.addTest "a scout" (do
      return assertEqual (((Except.ok "scout built" : Except String String), ({ heads := 0, arms := 0, wheels := 0 } : RobotFactory.Stock))) (Id.run ((RobotFactory.buildRobot .scout).run.run ({ heads := 1, arms := 0, wheels := 3 } : RobotFactory.Stock)))) (taskId := some 2)
  |>.addTest "a lifter" (do
      return assertEqual (((Except.ok "lifter built" : Except String String), ({ heads := 1, arms := 1, wheels := 2 } : RobotFactory.Stock))) (Id.run ((RobotFactory.buildRobot .lifter).run.run ({ heads := 2, arms := 3, wheels := 4 } : RobotFactory.Stock)))) (taskId := some 2)
  |>.addTest "a lifter without enough arms" (do
      return assertEqual (((Except.error "out of arms" : Except String String), ({ heads := 0, arms := 0, wheels := 2 } : RobotFactory.Stock))) (Id.run ((RobotFactory.buildRobot .lifter).run.run ({ heads := 1, arms := 1, wheels := 2 } : RobotFactory.Stock)))) (taskId := some 2)
  |>.addTest "a scout without a head" (do
      return assertEqual (((Except.error "out of heads" : Except String String), ({ heads := 0, arms := 0, wheels := 3 } : RobotFactory.Stock))) (Id.run ((RobotFactory.buildRobot .scout).run.run ({ heads := 0, arms := 0, wheels := 3 } : RobotFactory.Stock)))) (taskId := some 2)
  |>.addTest "a scout without enough wheels" (do
      return assertEqual (((Except.error "out of wheels" : Except String String), ({ heads := 0, arms := 0, wheels := 0 } : RobotFactory.Stock))) (Id.run ((RobotFactory.buildRobot .scout).run.run ({ heads := 1, arms := 0, wheels := 2 } : RobotFactory.Stock)))) (taskId := some 2)
  |>.addTest "two scouts" (do
      return assertEqual (((Except.ok 2 : Except String Nat), ({ heads := 0, arms := 0, wheels := 0 } : RobotFactory.Stock))) (RobotFactory.buildAll ([.scout, .scout] : List RobotFactory.Model) (({ heads := 2, arms := 0, wheels := 6 } : RobotFactory.Stock)))) (taskId := some 3)
  |>.addTest "a lifter runs out of arms" (do
      return assertEqual (((Except.error "out of arms" : Except String Nat), ({ heads := 0, arms := 0, wheels := 2 } : RobotFactory.Stock))) (RobotFactory.buildAll ([.scout, .lifter] : List RobotFactory.Model) (({ heads := 2, arms := 1, wheels := 5 } : RobotFactory.Stock)))) (taskId := some 3)
  |>.addTest "no orders" (do
      return assertEqual (((Except.ok 0 : Except String Nat), ({ heads := 1, arms := 1, wheels := 1 } : RobotFactory.Stock))) (RobotFactory.buildAll ([] : List RobotFactory.Model) (({ heads := 1, arms := 1, wheels := 1 } : RobotFactory.Stock)))) (taskId := some 3)
  |>.addTest "the stock runs out after two robots" (do
      return assertEqual (((Except.error "out of wheels" : Except String Nat), ({ heads := 0, arms := 0, wheels := 0 } : RobotFactory.Stock))) (RobotFactory.buildAll ([.lifter, .scout, .scout] : List RobotFactory.Model) (({ heads := 3, arms := 2, wheels := 6 } : RobotFactory.Stock)))) (taskId := some 3)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [robotFactoryTests]
