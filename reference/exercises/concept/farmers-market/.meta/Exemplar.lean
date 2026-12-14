namespace FarmersMarket

structure Item where
  name : String
  price : Nat
  sold : Nat
  left : Nat
  deriving Repr

def earnings (items : List Item) : List Nat :=
  items.map (fun item => item.price * item.sold)

def soldOut (items : List Item) : List String :=
  items |>.filter (fun item => item.left == 0) |>.map (·.name)

def revenue (items : List Item) : Nat :=
  items.foldl (fun total item => total + item.price * item.sold) 0

def firstUnsold (items : List Item) : Option String :=
  (items.find? (fun item => item.sold == 0)).map (·.name)

def restockList (items : List Item) (minimum : Nat) : List String :=
  items
    |>.filter (fun item => item.sold > 0 && item.left < minimum)
    |>.map (fun item => s!"{item.name}: {minimum - item.left}")

end FarmersMarket
