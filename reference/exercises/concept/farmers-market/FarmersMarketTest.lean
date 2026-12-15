import LeanTest
import FarmersMarket

open LeanTest

def farmersMarketTests : TestSuite :=
  (TestSuite.empty "FarmersMarket")
  |>.addTest "a single item" (do
      return assertEqual [1500] (FarmersMarket.earnings ([{ name := "apples", price := 50, sold := 30, left := 10 }] : List FarmersMarket.Item))) (taskId := some 1)
  |>.addTest "an item that sold nothing" (do
      return assertEqual [2400, 0] (FarmersMarket.earnings ([{ name := "honey", price := 800, sold := 3, left := 0 }, { name := "kale", price := 200, sold := 0, left := 12 }] : List FarmersMarket.Item))) (taskId := some 1)
  |>.addTest "no items" (do
      return assertEqual (([] : List Nat)) (FarmersMarket.earnings ([] : List FarmersMarket.Item))) (taskId := some 1)
  |>.addTest "one item sold out" (do
      return assertEqual ["honey"] (FarmersMarket.soldOut ([{ name := "honey", price := 800, sold := 3, left := 0 }, { name := "kale", price := 200, sold := 0, left := 12 }] : List FarmersMarket.Item))) (taskId := some 2)
  |>.addTest "nothing sold out when there are no items" (do
      return assertEqual (([] : List String)) (FarmersMarket.soldOut ([] : List FarmersMarket.Item))) (taskId := some 2)
  |>.addTest "several items sold out, in order" (do
      return assertEqual ["eggs", "honey"] (FarmersMarket.soldOut ([{ name := "eggs", price := 30, sold := 24, left := 0 }, { name := "kale", price := 200, sold := 0, left := 12 }, { name := "honey", price := 800, sold := 3, left := 0 }] : List FarmersMarket.Item))) (taskId := some 2)
  |>.addTest "two items" (do
      return assertEqual 3900 (FarmersMarket.revenue ([{ name := "honey", price := 800, sold := 3, left := 0 }, { name := "apples", price := 50, sold := 30, left := 10 }] : List FarmersMarket.Item))) (taskId := some 3)
  |>.addTest "no revenue without items" (do
      return assertEqual 0 (FarmersMarket.revenue ([] : List FarmersMarket.Item))) (taskId := some 3)
  |>.addTest "nothing sold" (do
      return assertEqual 0 (FarmersMarket.revenue ([{ name := "kale", price := 200, sold := 0, left := 12 }] : List FarmersMarket.Item))) (taskId := some 3)
  |>.addTest "one item sold nothing" (do
      return assertEqual (some "kale") (FarmersMarket.firstUnsold ([{ name := "honey", price := 800, sold := 3, left := 0 }, { name := "kale", price := 200, sold := 0, left := 12 }] : List FarmersMarket.Item))) (taskId := some 4)
  |>.addTest "every item sold" (do
      return assertEqual ((none : Option String)) (FarmersMarket.firstUnsold ([{ name := "honey", price := 800, sold := 3, left := 0 }] : List FarmersMarket.Item))) (taskId := some 4)
  |>.addTest "the first of several unsold items" (do
      return assertEqual (some "leeks") (FarmersMarket.firstUnsold ([{ name := "eggs", price := 30, sold := 24, left := 0 }, { name := "leeks", price := 150, sold := 0, left := 8 }, { name := "kale", price := 200, sold := 0, left := 12 }] : List FarmersMarket.Item))) (taskId := some 4)
  |>.addTest "an unsold item is not restocked" (do
      return assertEqual ["honey: 5"] (FarmersMarket.restockList ([{ name := "honey", price := 800, sold := 3, left := 0 }, { name := "kale", price := 200, sold := 0, left := 2 }] : List FarmersMarket.Item) 5)) (taskId := some 5)
  |>.addTest "two items to restock" (do
      return assertEqual ["apples: 10", "pears: 16"] (FarmersMarket.restockList ([{ name := "apples", price := 50, sold := 30, left := 10 }, { name := "pears", price := 60, sold := 12, left := 4 }] : List FarmersMarket.Item) 20)) (taskId := some 5)
  |>.addTest "an item at the minimum is not restocked" (do
      return assertEqual ["eggs: 10"] (FarmersMarket.restockList ([{ name := "apples", price := 50, sold := 30, left := 10 }, { name := "eggs", price := 30, sold := 24, left := 0 }] : List FarmersMarket.Item) 10)) (taskId := some 5)
  |>.addTest "nothing to restock without items" (do
      return assertEqual (([] : List String)) (FarmersMarket.restockList ([] : List FarmersMarket.Item) 10)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [farmersMarketTests]
