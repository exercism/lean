# Instructions

The hill road ends at the river Wend, and the only way across is the old ferry.
The current decides how long a crossing takes, so the ferryman charges by the hour, and more at night.
He remembers a mapmaker in a hurry, three days ago, and he will tell you more once you have worked out your own toll.

All prices are in silver coins.

## 1. Find long crossings

Passengers on a crossing of more than `3` hours get a bowl of stew.

Define `isLongCrossing`, a function that takes the number of hours a crossing takes.
It returns `true` when the crossing is longer than `3` hours.

```lean
#eval isLongCrossing 5 -- true
#eval isLongCrossing 3 -- false
```

## 2. Find the hourly rate

The longer the crossing, the cheaper each hour gets:

- crossings of up to `2` hours cost `4` silver per hour,
- crossings of up to `5` hours cost `3` silver per hour,
- longer crossings cost `2` silver per hour.

Define `hourlyRate`, a function that takes the number of hours a crossing takes.
It returns the price of one hour for a crossing of that length.

```lean
#eval hourlyRate 2 -- 4
#eval hourlyRate 4 -- 3
#eval hourlyRate 9 -- 2
```

## 3. Calculate the toll

Every hour of the crossing is charged at the hourly rate for that crossing.
At night, the ferryman also adds `5` silver for the lamps.

Define `toll`, a function with two parameters: the number of hours a crossing takes, and whether it is at night.
It returns the total price of the crossing.

```lean
#eval toll 4 false -- 12
#eval toll 4 true  -- 17
```

## 4. Cap the toll

By an old law of Saltmere, nobody pays more than `20` silver to cross the Wend.

Define `cappedToll`, a function with the same two parameters as `toll`.
It returns the price of the crossing, but never more than `20` silver.

```lean
#eval cappedToll 4 true -- 17
#eval cappedToll 9 true -- 20
```
