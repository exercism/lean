# Instructions

Your town has held its yearly fun run, and you are in charge of the results.
Each runner has a name and a finishing time in seconds:

```lean
structure Runner where
  name : String
  time : Nat
```

## 1. Compare two runners

The faster runner is ahead.
When two runners have the same time, they are listed in alphabetical order of their names.

Define `compareRunners`, a function with two parameters, two runners.
It returns `Ordering.lt` when the first runner is ahead of the second, `Ordering.gt` when the second is ahead, and `Ordering.eq` when both have the same time and name.

```lean
#eval compareRunners { name := "Ana", time := 1500 } { name := "Ben", time := 1620 } -- Ordering.lt
#eval compareRunners { name := "Cleo", time := 1500 } { name := "Ana", time := 1500 } -- Ordering.gt
```

## 2. Find the podium times

Define `podium`, a function that takes a list of finishing times.
It returns the three best times, from the best to the third best.
If there are fewer than three times, it returns all of them, sorted.

```lean
#eval podium [1620, 1500, 1910, 1555] -- [1500, 1555, 1620]
#eval podium [1700]                   -- [1700]
```

## 3. Rank the runners

Define `rankRunners`, a function that takes a list of runners.
It returns their names, from the first to the last runner.

```lean
#eval rankRunners [{ name := "Ben", time := 1620 }, { name := "Cleo", time := 1500 }, { name := "Ana", time := 1500 }] -- ["Ana", "Cleo", "Ben"]
#eval rankRunners [] -- []
```

## 4. Find a runner's place

Define `place`, a function with two parameters:

1. a list of runners,
2. a name.

It returns the place of the runner with that name, where the first runner is in place `1`, or `none` if no runner has that name.

```lean
#eval place [{ name := "Ben", time := 1620 }, { name := "Cleo", time := 1500 }, { name := "Ana", time := 1500 }] "Cleo" -- some 2
#eval place [{ name := "Ben", time := 1620 }] "Dara" -- none
```
