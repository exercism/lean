import LeanTest
import Quartermaster

open LeanTest

def quartermasterTests : TestSuite :=
  (TestSuite.empty "Quartermaster")
  |>.addTest "a single supply" (do
      return assertEqual [1500] (Quartermaster.costs ([{ name := "candles", cost := 50, used := 30, left := 10 }] : List Quartermaster.Supply))) (taskId := some 1)
  |>.addTest "a supply that was not used" (do
      return assertEqual [2400, 0] (Quartermaster.costs ([{ name := "oil", cost := 800, used := 3, left := 0 }, { name := "chalk", cost := 200, used := 0, left := 12 }] : List Quartermaster.Supply))) (taskId := some 1)
  |>.addTest "no supplies" (do
      return assertEqual (([] : List Nat)) (Quartermaster.costs ([] : List Quartermaster.Supply))) (taskId := some 1)
  |>.addTest "one supply ran out" (do
      return assertEqual ["oil"] (Quartermaster.ranOut ([{ name := "oil", cost := 800, used := 3, left := 0 }, { name := "chalk", cost := 200, used := 0, left := 12 }] : List Quartermaster.Supply))) (taskId := some 2)
  |>.addTest "nothing ran out when there are no supplies" (do
      return assertEqual (([] : List String)) (Quartermaster.ranOut ([] : List Quartermaster.Supply))) (taskId := some 2)
  |>.addTest "several supplies ran out, in order" (do
      return assertEqual ["biscuit", "oil"] (Quartermaster.ranOut ([{ name := "biscuit", cost := 30, used := 24, left := 0 }, { name := "chalk", cost := 200, used := 0, left := 12 }, { name := "oil", cost := 800, used := 3, left := 0 }] : List Quartermaster.Supply))) (taskId := some 2)
  |>.addTest "two supplies" (do
      return assertEqual 3900 (Quartermaster.totalCost ([{ name := "oil", cost := 800, used := 3, left := 0 }, { name := "candles", cost := 50, used := 30, left := 10 }] : List Quartermaster.Supply))) (taskId := some 3)
  |>.addTest "no cost without supplies" (do
      return assertEqual 0 (Quartermaster.totalCost ([] : List Quartermaster.Supply))) (taskId := some 3)
  |>.addTest "nothing used" (do
      return assertEqual 0 (Quartermaster.totalCost ([{ name := "chalk", cost := 200, used := 0, left := 12 }] : List Quartermaster.Supply))) (taskId := some 3)
  |>.addTest "one supply was not used" (do
      return assertEqual (some "chalk") (Quartermaster.firstUnused ([{ name := "oil", cost := 800, used := 3, left := 0 }, { name := "chalk", cost := 200, used := 0, left := 12 }] : List Quartermaster.Supply))) (taskId := some 4)
  |>.addTest "every supply was used" (do
      return assertEqual ((none : Option String)) (Quartermaster.firstUnused ([{ name := "oil", cost := 800, used := 3, left := 0 }] : List Quartermaster.Supply))) (taskId := some 4)
  |>.addTest "the first of several unused supplies" (do
      return assertEqual (some "nails") (Quartermaster.firstUnused ([{ name := "biscuit", cost := 30, used := 24, left := 0 }, { name := "nails", cost := 150, used := 0, left := 8 }, { name := "chalk", cost := 200, used := 0, left := 12 }] : List Quartermaster.Supply))) (taskId := some 4)
  |>.addTest "an unused supply is not restocked" (do
      return assertEqual ["oil: 5"] (Quartermaster.restockList ([{ name := "oil", cost := 800, used := 3, left := 0 }, { name := "chalk", cost := 200, used := 0, left := 2 }] : List Quartermaster.Supply) 5)) (taskId := some 5)
  |>.addTest "two supplies to restock" (do
      return assertEqual ["candles: 10", "rope: 16"] (Quartermaster.restockList ([{ name := "candles", cost := 50, used := 30, left := 10 }, { name := "rope", cost := 60, used := 12, left := 4 }] : List Quartermaster.Supply) 20)) (taskId := some 5)
  |>.addTest "a supply at the minimum is not restocked" (do
      return assertEqual ["biscuit: 10"] (Quartermaster.restockList ([{ name := "candles", cost := 50, used := 30, left := 10 }, { name := "biscuit", cost := 30, used := 24, left := 0 }] : List Quartermaster.Supply) 10)) (taskId := some 5)
  |>.addTest "nothing to restock without supplies" (do
      return assertEqual (([] : List String)) (Quartermaster.restockList ([] : List Quartermaster.Supply) 10)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [quartermasterTests]
