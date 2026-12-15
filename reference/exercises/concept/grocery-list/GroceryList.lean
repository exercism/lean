namespace GroceryList

/-- Returns the list with `item` added to the front, unless it is already on the list.
   Arguments:
   1. `item`: the item to add
   2. `list`: the grocery list
-/
def addItem (item : String) (list : List String) : List String :=
  sorry --remove this line and implement the function

/-- Returns the first item on `list`, or "nothing to buy". -/
def nextItem (list : List String) : String :=
  sorry --remove this line and implement the function

/-- Returns a short summary of `list`. -/
def describe (list : List String) : String :=
  sorry --remove this line and implement the function

/-- Returns the items that fit in the basket, and the items left on the list.
   Arguments:
   1. `list`: the grocery list
   2. `basketSize`: how many items fit in the basket
-/
def splitForBasket (list : List String) (basketSize : Nat) : List String × List String :=
  sorry --remove this line and implement the function

/-- Returns the item with the given number on `list`, counting from 1, or "no such item". -/
def itemAt (list : List String) (number : Nat) : String :=
  sorry --remove this line and implement the function

end GroceryList
