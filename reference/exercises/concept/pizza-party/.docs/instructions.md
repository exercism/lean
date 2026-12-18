# Instructions

You are throwing a party, and you are in charge of the pizza.
Every pizza is cut into `8` slices.
You know how many guests are coming, and how many slices each guest will eat.

## 1. Order enough pizza

Define `pizzasToOrder`, a function with two parameters: the number of guests, and the number of slices each guest eats.
It returns the smallest number of whole pizzas that has enough slices for everyone.

```lean
#eval pizzasToOrder 4 2  -- 1
#eval pizzasToOrder 10 3 -- 4
```

## 2. Count the leftovers

Define `leftoverSlices`, a function with the same two parameters as `pizzasToOrder`.
It returns how many slices will be left over after everyone has eaten.

```lean
#eval leftoverSlices 4 2  -- 0
#eval leftoverSlices 10 3 -- 2
```

## 3. Calculate the cost

A pizza costs `12` dollars.
When you order at least `5` pizzas, each pizza costs `10` dollars instead.

Define `partyCost`, a function with the same two parameters as `pizzasToOrder`.
It returns the price of the pizzas for the party, in dollars.

```lean
#eval partyCost 10 3 -- 48
#eval partyCost 15 3 -- 60
```

## 4. Share the cost

The guests share the cost of the pizza.
Each guest pays the same whole number of dollars, and together they must pay at least the full cost.

Define `costPerGuest`, a function with the same two parameters as `pizzasToOrder`.
It returns the smallest whole number of dollars each guest has to pay.
There is always at least one guest.

```lean
#eval costPerGuest 10 3 -- 5
#eval costPerGuest 15 3 -- 4
```
