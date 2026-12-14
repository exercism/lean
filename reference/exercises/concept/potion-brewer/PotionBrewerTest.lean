import LeanTest
import PotionBrewer

open LeanTest

def potionBrewerTests : TestSuite :=
  (TestSuite.empty "PotionBrewer")
  |>.addTest "adding twice" (do
      return assertEqual 16 (PotionBrewer.applyTwice (· + 3) 10)) (taskId := some 1)
  |>.addTest "doubling twice" (do
      return assertEqual 20 (PotionBrewer.applyTwice (· * 2) 5)) (taskId := some 1)
  |>.addTest "an ingredient with no effect" (do
      return assertEqual 7 (PotionBrewer.applyTwice (fun p => p) 7)) (taskId := some 1)
  |>.addTest "a booster of 5" (do
      return assertEqual 15 (PotionBrewer.boost 5 10)) (taskId := some 2)
  |>.addTest "a booster of 0" (do
      return assertEqual 10 (PotionBrewer.boost 0 10)) (taskId := some 2)
  |>.addTest "a booster added twice" (do
      return assertEqual 20 (PotionBrewer.applyTwice (PotionBrewer.boost 5) 10)) (taskId := some 2)
  |>.addTest "boost, then double" (do
      return assertEqual 26 (PotionBrewer.brew (PotionBrewer.boost 3) (· * 2) 10)) (taskId := some 3)
  |>.addTest "double, then boost" (do
      return assertEqual 23 (PotionBrewer.brew (· * 2) (PotionBrewer.boost 3) 10)) (taskId := some 3)
  |>.addTest "two boosters" (do
      return assertEqual 3 (PotionBrewer.brew (PotionBrewer.boost 1) (PotionBrewer.boost 2) 0)) (taskId := some 3)
  |>.addTest "a potion above the limit" (do
      return assertEqual 50 (PotionBrewer.stabilize 50 (· * 10) 7)) (taskId := some 4)
  |>.addTest "a potion below the limit" (do
      return assertEqual 17 (PotionBrewer.stabilize 50 (PotionBrewer.boost 10) 7)) (taskId := some 4)
  |>.addTest "a potion exactly at the limit" (do
      return assertEqual 20 (PotionBrewer.stabilize 20 (· * 2) 10)) (taskId := some 4)
  |>.addTest "a stabilizer used as an ingredient" (do
      return assertEqual 51 (PotionBrewer.brew (PotionBrewer.stabilize 50 (· * 10)) (PotionBrewer.boost 1) 7)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [potionBrewerTests]
