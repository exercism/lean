namespace Quartermaster

structure Supply where
  name : String
  cost : Nat
  used : Nat
  left : Nat
  deriving Repr

def costs (supplies : List Supply) : List Nat :=
  supplies.map (fun supply => supply.cost * supply.used)

def ranOut (supplies : List Supply) : List String :=
  supplies |>.filter (fun supply => supply.left == 0) |>.map (·.name)

def totalCost (supplies : List Supply) : Nat :=
  supplies.foldl (fun total supply => total + supply.cost * supply.used) 0

def firstUnused (supplies : List Supply) : Option String :=
  (supplies.find? (fun supply => supply.used == 0)).map (·.name)

def restockList (supplies : List Supply) (minimum : Nat) : List String :=
  supplies
    |>.filter (fun supply => supply.used > 0 && supply.left < minimum)
    |>.map (fun supply => s!"{supply.name}: {minimum - supply.left}")

end Quartermaster
