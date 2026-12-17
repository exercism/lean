# Instructions

On the far bank of the Wend lies the last market before the hills, and a mule train is about to leave for the upper river.
You may travel with it if you see to the food.
Rations are sold in crates of `8`, and you know how many travelers there are, and how many rations each of them needs for the road.

## 1. Buy enough crates

Define `cratesToBuy`, a function with two parameters: the number of travelers, and the number of rations each traveler needs.
It returns the smallest number of whole crates that has enough rations for everyone.

```lean
#eval cratesToBuy 4 2  -- 1
#eval cratesToBuy 10 3 -- 4
```

## 2. Count the spare rations

Define `spareRations`, a function with the same two parameters as `cratesToBuy`.
It returns how many rations will be left over at the end of the road.

```lean
#eval spareRations 4 2  -- 0
#eval spareRations 10 3 -- 2
```

## 3. Calculate the cost

A crate costs `12` silver.
When you buy at least `5` crates, each crate costs `10` silver instead.

Define `supplyCost`, a function with the same two parameters as `cratesToBuy`.
It returns the price of the crates for the journey, in silver.

```lean
#eval supplyCost 10 3 -- 48
#eval supplyCost 15 3 -- 60
```

## 4. Share the cost

The travelers share the cost of the crates.
Each traveler pays the same whole number of silver coins, and together they must pay at least the full cost.

Define `costPerTraveler`, a function with the same two parameters as `cratesToBuy`.
It returns the smallest whole number of silver coins each traveler has to pay.
There is always at least one traveler.

```lean
#eval costPerTraveler 10 3 -- 5
#eval costPerTraveler 15 3 -- 4
```
