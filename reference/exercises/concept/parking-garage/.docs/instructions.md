# Instructions

You run a parking garage downtown.
The price of parking depends on how long a car stays, and on whether it is a weekend.
Your job is to write the functions that calculate what drivers pay.

All prices are in whole dollars.

## 1. Find long stays

Drivers who stay more than `3` hours get a free coffee.

Define `isLongStay`, a function that takes the number of hours a car was parked.
It returns `true` when the stay is longer than `3` hours.

```lean
#eval isLongStay 5 -- true
#eval isLongStay 3 -- false
```

## 2. Find the hourly rate

The longer a car stays, the cheaper each hour gets:

- stays of up to `2` hours cost `4` dollars per hour,
- stays of up to `5` hours cost `3` dollars per hour,
- longer stays cost `2` dollars per hour.

Define `hourlyRate`, a function that takes the number of hours a car was parked.
It returns the price of one hour for a stay of that length.

```lean
#eval hourlyRate 2 -- 4
#eval hourlyRate 4 -- 3
#eval hourlyRate 9 -- 2
```

## 3. Calculate the fee

Every hour of the stay is charged at the hourly rate for that stay.
On weekends, the garage also adds a surcharge of `5` dollars.

Define `fee`, a function with two parameters: the number of hours a car was parked, and whether it is a weekend.
It returns the total price of the stay.

```lean
#eval fee 4 false -- 12
#eval fee 4 true  -- 17
```

## 4. Cap the fee

Nobody ever pays more than `20` dollars for a stay.

Define `cappedFee`, a function with the same two parameters as `fee`.
It returns the price of the stay, but never more than `20` dollars.

```lean
#eval cappedFee 4 true  -- 17
#eval cappedFee 9 true  -- 20
```
