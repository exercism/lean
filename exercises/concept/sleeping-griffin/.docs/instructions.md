# Instructions

The mule train's road ends at a crossroads, in front of an inn called the Sleeping Griffin.
Ilva slept here for two nights, and the innkeeper will tell you what she saw of her, once the kitchen is quiet.
Until then you help with the reckoning.

Most guests order "the usual": a bowl of stew with two ladles, and no bread.
Some want more ladles, or bread, and whole crews order supper together.

All prices are in silver coins.

## 1. Price a meal

Every ladle of stew costs `2` silver, and bread adds `1` silver.
Unless the guest asks otherwise, a meal has `2` ladles and no bread.

Define `mealPrice`, a function with two parameters: the number of ladles, and whether the meal comes with bread.
Both parameters have the default values described above.
It returns the price of one meal.

```lean
#eval mealPrice                 -- 4
#eval mealPrice 3               -- 6
#eval mealPrice (bread := true) -- 5
```

## 2. Price a table

A table orders a number of identical meals.

Define `tablePrice`, a function with three parameters: the number of meals, the number of ladles in each meal, and whether the meals come with bread.
The last two parameters have the same default values as in `mealPrice`.
It returns the price of the whole table.

```lean
#eval tablePrice 3                 -- 12
#eval tablePrice 2 (bread := true) -- 10
#eval tablePrice 2 1 true          -- 6
```

## 3. Apply a discount

The innkeeper sometimes takes a percentage off the price.
The usual discount is `10` percent.
Discounts are rounded down to a whole number of silver coins.

Define `withDiscount`, a function with two parameters: a price, and the discount in percent, which is `10` by default.
It returns the price after the discount.

```lean
#eval withDiscount 50                 -- 45
#eval withDiscount 50 (percent := 20) -- 40
#eval withDiscount 15                 -- 14
```

## 4. Price supper for a crew

A crew orders one meal per person.
Every meal has the usual number of ladles, with bread.
Crews of `10` people or more get a discount of `15` percent.

Define `crewSupper`, a function that takes the number of people in the crew.
It returns the price of the crew's supper.

```lean
#eval crewSupper 4  -- 20
#eval crewSupper 10 -- 43
```
