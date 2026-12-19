# Instructions

Most of Ilva's journal is in cipher, but one page is not: a sketch of the hill road behind Saltmere, with times and heights noted along it.
It is the only lead you have, so you fill a canteen and walk the same road, keeping a log to check against hers.

## 1. Convert hours and minutes to total minutes

Ilva wrote down how long each stretch of the road took her, in hours and minutes.

Define `totalMinutes`, a function with two `Nat` parameters, hours and minutes.
It returns the total number of minutes.

```lean
#eval totalMinutes 2 30 -- 150
#eval totalMinutes 0 45 -- 45
```

## 2. Split total minutes back into hours and minutes

Your own log counts minutes only.

Define `fullHours`, a function that takes a total number of minutes.
It returns how many full hours that is.

Define `remainingMinutes`, a function that takes a total number of minutes.
It returns the minutes left over after the full hours.

```lean
#eval fullHours 150        -- 2
#eval remainingMinutes 150 -- 30
#eval fullHours 45         -- 0
#eval remainingMinutes 45  -- 45
```

## 3. Calculate the water left in the canteen

There is no spring on the hill road.

Define `waterLeft`, a function with two `Nat` parameters, the canteen's capacity and the water already used, both in milliliters.
It returns how much water is left.

A canteen can never hold less than `0` water.

```lean
#eval waterLeft 2000 500  -- 1500
#eval waterLeft 2000 5000 -- 0
```

## 4. Calculate the elevation change

Ilva noted the altitude at every bend of the road.

Define `elevationChange`, a function with two `Int` parameters, the starting and the final altitude, in meters.
It returns the difference between them.
The result is negative when the road went downhill.

```lean
#eval elevationChange 1200 1450 -- 250
#eval elevationChange 1200 950  -- -250
```
