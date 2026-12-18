namespace GroceryList

def addItem (item : String) (list : List String) : List String :=
  if list.contains item then list else item :: list

def nextItem (list : List String) : String :=
  list.head?.getD "nothing to buy"

def describe (list : List String) : String :=
  match list with
  | [] => "empty"
  | [x] => s!"only {x}"
  | [x, y] => s!"{x} and {y}"
  | x :: rest => s!"{x} and {rest.length} more"

def splitForBasket (list : List String) (basketSize : Nat) : List String × List String :=
  (list.take basketSize, list.drop basketSize)

def itemAt (list : List String) (number : Nat) : String :=
  list[number - 1]?.getD "no such item"

end GroceryList
