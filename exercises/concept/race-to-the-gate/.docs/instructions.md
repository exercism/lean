# Instructions

The riddle duels end level, and for that the guild's law has a second answer: a race.
The two crews run it one runner at a time, from the camp through a mile of tunnels to the inner gate of the mines, timed by Brann's watch.
Each runner has a name and a time in seconds:

```lean
structure Runner where
  name : String
  time : Nat
```

Some examples below use these runners:

```lean
def runners : List Runner :=
  [{ name := "Sefa", time := 1620 }, { name := "Tobin", time := 1500 }, { name := "Brann", time := 1500 }]
```

## 1. Compare two runners

The faster runner is ahead.
When two runners have the same time, they are listed in alphabetical order of their names.

Define `compareRunners`, a function that takes two runners.
It returns `Ordering.lt` when the first runner is ahead of the second, `Ordering.gt` when the second is ahead, and `Ordering.eq` when both have the same time and name.

```lean
#eval compareRunners { name := "Brann", time := 1500 } { name := "Sefa", time := 1620 }  -- Ordering.lt
#eval compareRunners { name := "Tobin", time := 1500 } { name := "Brann", time := 1500 } -- Ordering.gt
```

## 2. Find the three best times

Define `podium`, a function that takes a list of times.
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
#eval rankRunners runners -- ["Brann", "Tobin", "Sefa"]
#eval rankRunners []      -- []
```

## 4. Find a runner's place

Define `place`, a function with two parameters:

1. a list of runners,
2. a name.

It returns the place of the runner with that name, where the first runner is in place `1`, or `none` if no runner has that name.

```lean
#eval place runners "Tobin" -- some 2
#eval place runners "Mirel" -- none
```
