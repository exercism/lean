import LeanTest
import ExpeditionRations

open LeanTest

def expeditionRationsTests : TestSuite :=
  (TestSuite.empty "ExpeditionRations")
  |>.addTest "exactly one crate" (do
      return assertEqual 1 (ExpeditionRations.cratesToBuy 4 2)) (taskId := some 1)
  |>.addTest "rounding up to a whole crate" (do
      return assertEqual 4 (ExpeditionRations.cratesToBuy 10 3)) (taskId := some 1)
  |>.addTest "one extra ration needs a whole crate" (do
      return assertEqual 2 (ExpeditionRations.cratesToBuy 9 1)) (taskId := some 1)
  |>.addTest "no travelers, no crates" (do
      return assertEqual 0 (ExpeditionRations.cratesToBuy 0 3)) (taskId := some 1)
  |>.addTest "no spare rations" (do
      return assertEqual 0 (ExpeditionRations.spareRations 4 2)) (taskId := some 2)
  |>.addTest "two spare rations" (do
      return assertEqual 2 (ExpeditionRations.spareRations 10 3)) (taskId := some 2)
  |>.addTest "seven spare rations" (do
      return assertEqual 7 (ExpeditionRations.spareRations 9 1)) (taskId := some 2)
  |>.addTest "a small order at full price" (do
      return assertEqual 48 (ExpeditionRations.supplyCost 10 3)) (taskId := some 3)
  |>.addTest "a large order at the lower price" (do
      return assertEqual 60 (ExpeditionRations.supplyCost 15 3)) (taskId := some 3)
  |>.addTest "exactly five crates get the lower price" (do
      return assertEqual 50 (ExpeditionRations.supplyCost 20 2)) (taskId := some 3)
  |>.addTest "four crates do not get the lower price" (do
      return assertEqual 48 (ExpeditionRations.supplyCost 16 2)) (taskId := some 3)
  |>.addTest "rounding the share up" (do
      return assertEqual 5 (ExpeditionRations.costPerTraveler 10 3)) (taskId := some 4)
  |>.addTest "an even share" (do
      return assertEqual 4 (ExpeditionRations.costPerTraveler 15 3)) (taskId := some 4)
  |>.addTest "a single traveler pays everything" (do
      return assertEqual 12 (ExpeditionRations.costPerTraveler 1 4)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [expeditionRationsTests]
