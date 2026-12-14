import LeanTest
import PizzaParty

open LeanTest

def pizzaPartyTests : TestSuite :=
  (TestSuite.empty "PizzaParty")
  |>.addTest "exactly one pizza" (do
      return assertEqual 1 (PizzaParty.pizzasToOrder 4 2)) (taskId := some 1)
  |>.addTest "rounding up to a whole pizza" (do
      return assertEqual 4 (PizzaParty.pizzasToOrder 10 3)) (taskId := some 1)
  |>.addTest "one extra slice needs a whole pizza" (do
      return assertEqual 2 (PizzaParty.pizzasToOrder 9 1)) (taskId := some 1)
  |>.addTest "no guests, no pizza" (do
      return assertEqual 0 (PizzaParty.pizzasToOrder 0 3)) (taskId := some 1)
  |>.addTest "no leftovers" (do
      return assertEqual 0 (PizzaParty.leftoverSlices 4 2)) (taskId := some 2)
  |>.addTest "two leftover slices" (do
      return assertEqual 2 (PizzaParty.leftoverSlices 10 3)) (taskId := some 2)
  |>.addTest "seven leftover slices" (do
      return assertEqual 7 (PizzaParty.leftoverSlices 9 1)) (taskId := some 2)
  |>.addTest "a small order at full price" (do
      return assertEqual 48 (PizzaParty.partyCost 10 3)) (taskId := some 3)
  |>.addTest "a large order at the discount price" (do
      return assertEqual 60 (PizzaParty.partyCost 15 3)) (taskId := some 3)
  |>.addTest "exactly five pizzas get the discount" (do
      return assertEqual 50 (PizzaParty.partyCost 20 2)) (taskId := some 3)
  |>.addTest "four pizzas do not get the discount" (do
      return assertEqual 48 (PizzaParty.partyCost 16 2)) (taskId := some 3)
  |>.addTest "rounding the share up" (do
      return assertEqual 5 (PizzaParty.costPerGuest 10 3)) (taskId := some 4)
  |>.addTest "an even share" (do
      return assertEqual 4 (PizzaParty.costPerGuest 15 3)) (taskId := some 4)
  |>.addTest "a single guest pays everything" (do
      return assertEqual 12 (PizzaParty.costPerGuest 1 4)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [pizzaPartyTests]
