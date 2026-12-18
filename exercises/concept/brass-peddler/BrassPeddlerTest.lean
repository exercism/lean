import LeanTest
import BrassPeddler

open LeanTest

def brassPeddlerTests : TestSuite :=
  (TestSuite.empty "BrassPeddler")
  |>.addTest "code 1 is rope" (do
      return assertEqual "rope" (BrassPeddler.wareName 1)) (taskId := some 1)
  |>.addTest "code 2 is candles" (do
      return assertEqual "candles" (BrassPeddler.wareName 2)) (taskId := some 1)
  |>.addTest "code 3 is chalk" (do
      return assertEqual "chalk" (BrassPeddler.wareName 3)) (taskId := some 1)
  |>.addTest "code 0 is unknown" (do
      return assertEqual "unknown" (BrassPeddler.wareName 0)) (taskId := some 1)
  |>.addTest "code 7 is unknown" (do
      return assertEqual "unknown" (BrassPeddler.wareName 7)) (taskId := some 1)
  |>.addTest "an uppercase A" (do
      return assertEqual 1 (BrassPeddler.shelfOf ('A'))) (taskId := some 2)
  |>.addTest "an uppercase B" (do
      return assertEqual 2 (BrassPeddler.shelfOf ('B'))) (taskId := some 2)
  |>.addTest "a lowercase c" (do
      return assertEqual 3 (BrassPeddler.shelfOf ('c'))) (taskId := some 2)
  |>.addTest "a lowercase a" (do
      return assertEqual 1 (BrassPeddler.shelfOf ('a'))) (taskId := some 2)
  |>.addTest "another letter" (do
      return assertEqual 0 (BrassPeddler.shelfOf ('D'))) (taskId := some 2)
  |>.addTest "a symbol" (do
      return assertEqual 0 (BrassPeddler.shelfOf ('?'))) (taskId := some 2)
  |>.addTest "shelf 1 without a token" (do
      return assertEqual 2 (BrassPeddler.price 1 false)) (taskId := some 3)
  |>.addTest "shelf 1 with a token" (do
      return assertEqual 2 (BrassPeddler.price 1 true)) (taskId := some 3)
  |>.addTest "shelf 2 without a token" (do
      return assertEqual 3 (BrassPeddler.price 2 false)) (taskId := some 3)
  |>.addTest "shelf 2 with a token" (do
      return assertEqual 2 (BrassPeddler.price 2 true)) (taskId := some 3)
  |>.addTest "shelf 3 without a token" (do
      return assertEqual 4 (BrassPeddler.price 3 false)) (taskId := some 3)
  |>.addTest "shelf 3 with a token" (do
      return assertEqual 3 (BrassPeddler.price 3 true)) (taskId := some 3)
  |>.addTest "a shelf that does not exist" (do
      return assertEqual 0 (BrassPeddler.price 5 true)) (taskId := some 3)
  |>.addTest "no coins" (do
      return assertEqual "No change" (BrassPeddler.changeMessage 0)) (taskId := some 4)
  |>.addTest "one coin" (do
      return assertEqual "1 coin returned" (BrassPeddler.changeMessage 1)) (taskId := some 4)
  |>.addTest "two coins" (do
      return assertEqual "2 coins returned" (BrassPeddler.changeMessage 2)) (taskId := some 4)
  |>.addTest "many coins" (do
      return assertEqual "12 coins returned" (BrassPeddler.changeMessage 12)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [brassPeddlerTests]
