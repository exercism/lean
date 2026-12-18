namespace CoffeeOrder

def drinkPrice (shots : Nat := 2) (milk : Bool := false) : Nat :=
  shots * 2 + (if milk then 1 else 0)

def orderPrice (drinks : Nat) (shots : Nat := 2) (milk : Bool := false) : Nat :=
  drinks * drinkPrice shots milk

def withDiscount (price : Nat) (percent : Nat := 10) : Nat :=
  price - price * percent / 100

def officeOrder (people : Nat) : Nat :=
  let price := orderPrice people (milk := true)
  if people >= 10 then withDiscount price (percent := 15) else price

end CoffeeOrder
