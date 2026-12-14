# Instructions

You work at a small coffee shop.
Most customers order the house coffee: a double shot of espresso, without milk.
Some customers want more shots, or milk, and the office next door orders in bulk.

All prices are in whole dollars.

## 1. Price a drink

Every shot of espresso costs `2` dollars, and milk adds `1` dollar.
Unless the customer asks otherwise, a drink has `2` shots and no milk.

Define `drinkPrice`, a function with two parameters: the number of shots, and whether the drink has milk.
Both parameters have the default values described above.
It returns the price of one drink.

```lean
#eval drinkPrice                -- 4
#eval drinkPrice 3              -- 6
#eval drinkPrice (milk := true) -- 5
```

## 2. Price an order

An order is a number of identical drinks.

Define `orderPrice`, a function with three parameters: the number of drinks, the number of shots in each drink, and whether the drinks have milk.
The last two parameters have the same default values as in `drinkPrice`.
It returns the price of the whole order.

```lean
#eval orderPrice 3                -- 12
#eval orderPrice 2 (milk := true) -- 10
#eval orderPrice 2 1 true         -- 6
```

## 3. Apply a discount

The shop sometimes gives a discount of a percentage of the price.
The usual discount is `10` percent.
Discounts are rounded down to a whole number of dollars.

Define `withDiscount`, a function with two parameters: a price, and the discount in percent, which is `10` by default.
It returns the price after the discount.

```lean
#eval withDiscount 50                  -- 45
#eval withDiscount 50 (percent := 20)  -- 40
#eval withDiscount 15                  -- 14
```

## 4. Price the office order

The office next door orders one drink per person.
Every drink has the usual number of shots, with milk.
Orders for `10` people or more get a discount of `15` percent.

Define `officeOrder`, a function that takes the number of people.
It returns the price of the office's order.

```lean
#eval officeOrder 4  -- 20
#eval officeOrder 10 -- 43
```
