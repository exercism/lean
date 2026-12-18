import LeanTest
import CoffeeOrder

open LeanTest

def coffeeOrderTests : TestSuite :=
  (TestSuite.empty "CoffeeOrder")
  |>.addTest "the house coffee" (do
      return assertEqual 4 CoffeeOrder.drinkPrice) (taskId := some 1)
  |>.addTest "three shots" (do
      return assertEqual 6 (CoffeeOrder.drinkPrice 3)) (taskId := some 1)
  |>.addTest "the house coffee with milk" (do
      return assertEqual 5 (CoffeeOrder.drinkPrice (milk := true))) (taskId := some 1)
  |>.addTest "one shot with milk" (do
      return assertEqual 3 (CoffeeOrder.drinkPrice 1 true)) (taskId := some 1)
  |>.addTest "three house coffees" (do
      return assertEqual 12 (CoffeeOrder.orderPrice 3)) (taskId := some 2)
  |>.addTest "two house coffees with milk" (do
      return assertEqual 10 (CoffeeOrder.orderPrice 2 (milk := true))) (taskId := some 2)
  |>.addTest "two single shots with milk" (do
      return assertEqual 6 (CoffeeOrder.orderPrice 2 1 true)) (taskId := some 2)
  |>.addTest "four triple shots" (do
      return assertEqual 24 (CoffeeOrder.orderPrice 4 3)) (taskId := some 2)
  |>.addTest "the usual discount" (do
      return assertEqual 45 (CoffeeOrder.withDiscount 50)) (taskId := some 3)
  |>.addTest "a bigger discount" (do
      return assertEqual 40 (CoffeeOrder.withDiscount 50 (percent := 20))) (taskId := some 3)
  |>.addTest "the discount is rounded down" (do
      return assertEqual 14 (CoffeeOrder.withDiscount 15)) (taskId := some 3)
  |>.addTest "no discount" (do
      return assertEqual 30 (CoffeeOrder.withDiscount 30 0)) (taskId := some 3)
  |>.addTest "a small office order" (do
      return assertEqual 20 (CoffeeOrder.officeOrder 4)) (taskId := some 4)
  |>.addTest "ten people get the discount" (do
      return assertEqual 43 (CoffeeOrder.officeOrder 10)) (taskId := some 4)
  |>.addTest "nine people do not get the discount" (do
      return assertEqual 45 (CoffeeOrder.officeOrder 9)) (taskId := some 4)
  |>.addTest "a large office order" (do
      return assertEqual 85 (CoffeeOrder.officeOrder 20)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [coffeeOrderTests]
