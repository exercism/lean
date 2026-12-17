import LeanTest
import ForeignCoins

open LeanTest

def foreignCoinsTests : TestSuite :=
  (TestSuite.empty "ForeignCoins")
  |>.addTest "a few coins" (do
      return assertEqual (({ value := 123 } : ForeignCoins.Coppers)) (((({ suns := 2, moons := 1, stars := 0, grains := 3 } : ForeignCoins.Coins) : ForeignCoins.Coppers)))) (taskId := some 1)
  |>.addTest "no coins" (do
      return assertEqual (({ value := 0 } : ForeignCoins.Coppers)) (((({ suns := 0, moons := 0, stars := 0, grains := 0 } : ForeignCoins.Coins) : ForeignCoins.Coppers)))) (taskId := some 1)
  |>.addTest "every kind of coin" (do
      return assertEqual (({ value := 281 } : ForeignCoins.Coppers)) (((({ suns := 4, moons := 3, stars := 2, grains := 1 } : ForeignCoins.Coins) : ForeignCoins.Coppers)))) (taskId := some 1)
  |>.addTest "a positive balance" (do
      return assertEqual 350 (ForeignCoins.balanceAfter 100 500 250)) (taskId := some 2)
  |>.addTest "a negative balance" (do
      return assertEqual (-150) (ForeignCoins.balanceAfter 100 50 300)) (taskId := some 2)
  |>.addTest "starting below zero" (do
      return assertEqual 200 (ForeignCoins.balanceAfter (-200) 500 100)) (taskId := some 2)
  |>.addTest "spending more than was earned from zero" (do
      return assertEqual (-300) (ForeignCoins.balanceAfter 0 100 400)) (taskId := some 2)
  |>.addTest "enough coins" (do
      return assertEqual true (ForeignCoins.canAfford ({ suns := 2, moons := 1, stars := 0, grains := 3 } : ForeignCoins.Coins) ({ value := 120 } : ForeignCoins.Coppers))) (taskId := some 3)
  |>.addTest "not enough coins" (do
      return assertEqual false (ForeignCoins.canAfford ({ suns := 2, moons := 1, stars := 0, grains := 3 } : ForeignCoins.Coins) ({ value := 150 } : ForeignCoins.Coppers))) (taskId := some 3)
  |>.addTest "exactly enough coins" (do
      return assertEqual true (ForeignCoins.canAfford ({ suns := 0, moons := 0, stars := 3, grains := 2 } : ForeignCoins.Coins) ({ value := 32 } : ForeignCoins.Coppers))) (taskId := some 3)
  |>.addTest "the debt of a negative balance" (do
      return assertEqual 150 (ForeignCoins.debt (-150))) (taskId := some 4)
  |>.addTest "no debt with a positive balance" (do
      return assertEqual 0 (ForeignCoins.debt 350)) (taskId := some 4)
  |>.addTest "a zero balance" (do
      return assertEqual 0 (ForeignCoins.debt 0)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [foreignCoinsTests]
