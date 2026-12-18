namespace SleepingGriffin

/-- Returns the price of one meal.
   Add the default values to the parameters below.
   Arguments:
   1. `ladles`: the number of ladles of stew, 2 by default
   2. `bread`: whether the meal comes with bread, `false` by default
-/
def mealPrice (ladles : Nat) (bread : Bool) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the price of a table of identical meals.
   Arguments:
   1. `meals`: the number of meals
   2. `ladles`: the number of ladles of stew in each meal, 2 by default
   3. `bread`: whether the meals come with bread, `false` by default
-/
def tablePrice (meals : Nat) (ladles : Nat := 2) (bread : Bool := false) : Nat :=
  sorry --remove this line and implement the function

/-- Returns a price after a discount, rounding the discount down.
   Add the default value to the `percent` parameter below.
   Arguments:
   1. `price`: the price before the discount
   2. `percent`: the discount in percent, 10 by default
-/
def withDiscount (price : Nat) (percent : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the price of supper for a crew of `crew` people. -/
def crewSupper (crew : Nat) : Nat :=
  sorry --remove this line and implement the function

end SleepingGriffin
