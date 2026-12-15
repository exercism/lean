import LeanTest
import GroceryList

open LeanTest

def groceryListTests : TestSuite :=
  (TestSuite.empty "GroceryList")
  |>.addTest "adding a new item" (do
      return assertEqual ["milk", "eggs", "bread"] (GroceryList.addItem "milk" ["eggs", "bread"])) (taskId := some 1)
  |>.addTest "adding an item that is already there" (do
      return assertEqual ["eggs", "bread"] (GroceryList.addItem "eggs" ["eggs", "bread"])) (taskId := some 1)
  |>.addTest "adding an item that is at the end" (do
      return assertEqual ["eggs", "bread"] (GroceryList.addItem "bread" ["eggs", "bread"])) (taskId := some 1)
  |>.addTest "adding to an empty list" (do
      return assertEqual ["tea"] (GroceryList.addItem "tea" ([]))) (taskId := some 1)
  |>.addTest "the next item" (do
      return assertEqual "eggs" (GroceryList.nextItem ["eggs", "bread"])) (taskId := some 2)
  |>.addTest "an empty list" (do
      return assertEqual "nothing to buy" (GroceryList.nextItem ([]))) (taskId := some 2)
  |>.addTest "describing an empty list" (do
      return assertEqual "empty" (GroceryList.describe ([]))) (taskId := some 3)
  |>.addTest "one item" (do
      return assertEqual "only eggs" (GroceryList.describe ["eggs"])) (taskId := some 3)
  |>.addTest "two items" (do
      return assertEqual "eggs and bread" (GroceryList.describe ["eggs", "bread"])) (taskId := some 3)
  |>.addTest "three items" (do
      return assertEqual "eggs and 2 more" (GroceryList.describe ["eggs", "bread", "milk"])) (taskId := some 3)
  |>.addTest "five items" (do
      return assertEqual "tea and 4 more" (GroceryList.describe ["tea", "eggs", "bread", "milk", "rice"])) (taskId := some 3)
  |>.addTest "a basket smaller than the list" (do
      return assertEqual ((["eggs", "bread"], ["milk"])) (GroceryList.splitForBasket ["eggs", "bread", "milk"] 2)) (taskId := some 4)
  |>.addTest "a basket larger than the list" (do
      return assertEqual ((["eggs"], [])) (GroceryList.splitForBasket ["eggs"] 5)) (taskId := some 4)
  |>.addTest "a basket of the same size as the list" (do
      return assertEqual ((["eggs", "tea"], [])) (GroceryList.splitForBasket ["eggs", "tea"] 2)) (taskId := some 4)
  |>.addTest "an empty basket" (do
      return assertEqual (([], ["eggs", "tea"])) (GroceryList.splitForBasket ["eggs", "tea"] 0)) (taskId := some 4)
  |>.addTest "the first item" (do
      return assertEqual "eggs" (GroceryList.itemAt ["eggs", "bread", "milk"] 1)) (taskId := some 5)
  |>.addTest "an item in the middle" (do
      return assertEqual "bread" (GroceryList.itemAt ["eggs", "bread", "milk"] 2)) (taskId := some 5)
  |>.addTest "the last item" (do
      return assertEqual "milk" (GroceryList.itemAt ["eggs", "bread", "milk"] 3)) (taskId := some 5)
  |>.addTest "a number past the end of the list" (do
      return assertEqual "no such item" (GroceryList.itemAt ["eggs"] 3)) (taskId := some 5)
  |>.addTest "an item on an empty list" (do
      return assertEqual "no such item" (GroceryList.itemAt ([]) 1)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [groceryListTests]
