namespace ExpeditionRations

def cratesToBuy (travelers rationsEach : Nat) : Nat :=
  let slices := travelers * rationsEach
  (slices + 7) / 8

def spareRations (travelers rationsEach : Nat) : Nat :=
  let pizzas := cratesToBuy travelers rationsEach
  pizzas * 8 - travelers * rationsEach

def supplyCost (travelers rationsEach : Nat) : Nat :=
  let pizzas := cratesToBuy travelers rationsEach
  pizzas * pricePerPizza pizzas
where
  pricePerPizza (pizzas : Nat) : Nat :=
    if pizzas >= 5 then 10 else 12

def costPerTraveler (travelers rationsEach : Nat) : Nat :=
  let cost := supplyCost travelers rationsEach
  (cost + travelers - 1) / travelers

end ExpeditionRations
