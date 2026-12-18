# Instructions

The mule train stops where the road does, at a landing on the upper Wend.
From here the only way inland is the Heron, an old steam launch.
Her skipper carried Ilva upriver four days ago, and she will carry you too, if you do the reckoning for the trip: how much coal it needs, what the coal costs, and how long you will be under way.

A launch's coal use is given in sacks per 100 kilometers.
Distances are always whole kilometers.

## 1. Calculate the coal needed

Define `coalNeeded`, a function with two parameters: the distance in kilometers (a `Nat`), and the launch's coal use in sacks per 100 kilometers (a `Float`).
It returns how many sacks of coal the trip needs.

```lean
#eval coalNeeded 250 6.0 -- 15.000000
#eval coalNeeded 120 7.5 -- 9.000000
```

## 2. Calculate the cost of the coal

Define `coalCost`, a function with three parameters: the distance in kilometers, the launch's coal use, and the price of one sack of coal.
It returns how much the coal for the trip costs.

```lean
#eval coalCost 250 6.0 1.5 -- 22.500000
#eval coalCost 120 7.5 2.0 -- 18.000000
```

## 3. Calculate the time under way

Define `travelHours`, a function with two parameters: the distance in kilometers, and the average speed in kilometers per hour (a `Float`).
It returns how many hours the trip takes.

```lean
#eval travelHours 300 80.0 -- 3.750000
#eval travelHours 90 60.0  -- 1.500000
```

## 4. Count the coaling stops

The Heron sets out with a full bunker.
Whenever the bunker runs empty, she puts in at a landing and fills it up again.

Define `coalingStops`, a function with three parameters: the distance in kilometers, the size of the bunker in sacks (a `Float`), and the launch's coal use.
It returns how many times the Heron has to stop for coal, as a `Nat`.
When a full bunker lasts exactly until the end of the trip, she does not need to stop.

```lean
#eval coalingStops 2500 50.0 5.0 -- 2
#eval coalingStops 800 50.0 5.0  -- 0
```
