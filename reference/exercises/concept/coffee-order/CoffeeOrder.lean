namespace CoffeeOrder

/-- Returns the price of one drink.
   Add the default values to the parameters below.
   Arguments:
   1. `shots`: the number of espresso shots, 2 by default
   2. `milk`: whether the drink has milk, `false` by default
-/
def drinkPrice (shots : Nat) (milk : Bool) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the price of an order of identical drinks.
   Arguments:
   1. `drinks`: the number of drinks
   2. `shots`: the number of espresso shots in each drink, 2 by default
   3. `milk`: whether the drinks have milk, `false` by default
-/
def orderPrice (drinks : Nat) (shots : Nat := 2) (milk : Bool := false) : Nat :=
  sorry --remove this line and implement the function

/-- Returns a price after a discount, rounding the discount down.
   Add the default value to the `percent` parameter below.
   Arguments:
   1. `price`: the price before the discount
   2. `percent`: the discount in percent, 10 by default
-/
def withDiscount (price : Nat) (percent : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the price of the office's order, for `people` people. -/
def officeOrder (people : Nat) : Nat :=
  sorry --remove this line and implement the function

end CoffeeOrder
