import LeanTest
import GolemWorkshop

open LeanTest

instance [BEq ε] [BEq α] : BEq (Except ε α) where
  beq
    | .ok a, .ok b => a == b
    | .error a, .error b => a == b
    | _, _ => false

def golemWorkshopTests : TestSuite :=
  (TestSuite.empty "GolemWorkshop")
  |>.addTest "an arm" (do
      return assertEqual (((Except.ok () : Except String Unit), ({ heads := 1, arms := 1, wheels := 0 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.takePart .arm).run.run ({ heads := 1, arms := 2, wheels := 0 } : GolemWorkshop.Stock)))) (taskId := some 1)
  |>.addTest "no wheels left" (do
      return assertEqual (((Except.error "out of wheels" : Except String Unit), ({ heads := 1, arms := 2, wheels := 0 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.takePart .wheel).run.run ({ heads := 1, arms := 2, wheels := 0 } : GolemWorkshop.Stock)))) (taskId := some 1)
  |>.addTest "the last head" (do
      return assertEqual (((Except.ok () : Except String Unit), ({ heads := 0, arms := 0, wheels := 0 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.takePart .head).run.run ({ heads := 1, arms := 0, wheels := 0 } : GolemWorkshop.Stock)))) (taskId := some 1)
  |>.addTest "no heads left" (do
      return assertEqual (((Except.error "out of heads" : Except String Unit), ({ heads := 0, arms := 5, wheels := 5 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.takePart .head).run.run ({ heads := 0, arms := 5, wheels := 5 } : GolemWorkshop.Stock)))) (taskId := some 1)
  |>.addTest "no arms left" (do
      return assertEqual (((Except.error "out of arms" : Except String Unit), ({ heads := 3, arms := 0, wheels := 5 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.takePart .arm).run.run ({ heads := 3, arms := 0, wheels := 5 } : GolemWorkshop.Stock)))) (taskId := some 1)
  |>.addTest "a wheel" (do
      return assertEqual (((Except.ok () : Except String Unit), ({ heads := 0, arms := 0, wheels := 8 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.takePart .wheel).run.run ({ heads := 0, arms := 0, wheels := 9 } : GolemWorkshop.Stock)))) (taskId := some 1)
  |>.addTest "a scout" (do
      return assertEqual (((Except.ok "scout built" : Except String String), ({ heads := 0, arms := 0, wheels := 0 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.buildGolem .scout).run.run ({ heads := 1, arms := 0, wheels := 3 } : GolemWorkshop.Stock)))) (taskId := some 2)
  |>.addTest "a lifter" (do
      return assertEqual (((Except.ok "lifter built" : Except String String), ({ heads := 1, arms := 1, wheels := 2 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.buildGolem .lifter).run.run ({ heads := 2, arms := 3, wheels := 4 } : GolemWorkshop.Stock)))) (taskId := some 2)
  |>.addTest "a lifter without enough arms" (do
      return assertEqual (((Except.error "out of arms" : Except String String), ({ heads := 0, arms := 0, wheels := 2 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.buildGolem .lifter).run.run ({ heads := 1, arms := 1, wheels := 2 } : GolemWorkshop.Stock)))) (taskId := some 2)
  |>.addTest "a scout without a head" (do
      return assertEqual (((Except.error "out of heads" : Except String String), ({ heads := 0, arms := 0, wheels := 3 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.buildGolem .scout).run.run ({ heads := 0, arms := 0, wheels := 3 } : GolemWorkshop.Stock)))) (taskId := some 2)
  |>.addTest "a scout without enough wheels" (do
      return assertEqual (((Except.error "out of wheels" : Except String String), ({ heads := 0, arms := 0, wheels := 0 } : GolemWorkshop.Stock))) (Id.run ((GolemWorkshop.buildGolem .scout).run.run ({ heads := 1, arms := 0, wheels := 2 } : GolemWorkshop.Stock)))) (taskId := some 2)
  |>.addTest "two scouts" (do
      return assertEqual (((Except.ok 2 : Except String Nat), ({ heads := 0, arms := 0, wheels := 0 } : GolemWorkshop.Stock))) (GolemWorkshop.buildAll ([.scout, .scout] : List GolemWorkshop.Model) (({ heads := 2, arms := 0, wheels := 6 } : GolemWorkshop.Stock)))) (taskId := some 3)
  |>.addTest "a lifter runs out of arms" (do
      return assertEqual (((Except.error "out of arms" : Except String Nat), ({ heads := 0, arms := 0, wheels := 2 } : GolemWorkshop.Stock))) (GolemWorkshop.buildAll ([.scout, .lifter] : List GolemWorkshop.Model) (({ heads := 2, arms := 1, wheels := 5 } : GolemWorkshop.Stock)))) (taskId := some 3)
  |>.addTest "no orders" (do
      return assertEqual (((Except.ok 0 : Except String Nat), ({ heads := 1, arms := 1, wheels := 1 } : GolemWorkshop.Stock))) (GolemWorkshop.buildAll ([] : List GolemWorkshop.Model) (({ heads := 1, arms := 1, wheels := 1 } : GolemWorkshop.Stock)))) (taskId := some 3)
  |>.addTest "the stock runs out after two golems" (do
      return assertEqual (((Except.error "out of wheels" : Except String Nat), ({ heads := 0, arms := 0, wheels := 0 } : GolemWorkshop.Stock))) (GolemWorkshop.buildAll ([.lifter, .scout, .scout] : List GolemWorkshop.Model) (({ heads := 3, arms := 2, wheels := 6 } : GolemWorkshop.Stock)))) (taskId := some 3)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [golemWorkshopTests]
