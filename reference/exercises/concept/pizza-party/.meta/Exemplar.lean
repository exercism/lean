namespace PizzaParty

def pizzasToOrder (guests slicesPerGuest : Nat) : Nat :=
  let slices := guests * slicesPerGuest
  (slices + 7) / 8

def leftoverSlices (guests slicesPerGuest : Nat) : Nat :=
  let pizzas := pizzasToOrder guests slicesPerGuest
  pizzas * 8 - guests * slicesPerGuest

def partyCost (guests slicesPerGuest : Nat) : Nat :=
  let pizzas := pizzasToOrder guests slicesPerGuest
  pizzas * pricePerPizza pizzas
where
  pricePerPizza (pizzas : Nat) : Nat :=
    if pizzas >= 5 then 10 else 12

def costPerGuest (guests slicesPerGuest : Nat) : Nat :=
  let cost := partyCost guests slicesPerGuest
  (cost + guests - 1) / guests

end PizzaParty
