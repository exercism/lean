# Instructions

Varro's crew comes back to its camp while you are still reading the log: six of them, and four of you.
Nobody draws a blade, because an old law of the mapmakers' guild says that a dispute below ground is settled by riddle duels.
You keep the tally, a `Std.HashMap String Nat` from the names of the duelists to their points.

Some examples below use this tally:

```lean
def tally : Std.HashMap String Nat := Std.HashMap.ofList [("Sefa", 6), ("Varro", 1)]
```

## 1. Add a duelist

Define `addDuelist`, a function with two parameters:

1. the tally,
2. the name of a duelist.

It returns the tally with the duelist added with `0` points.
A duelist who is already on the tally keeps their points.

```lean
#eval (addDuelist {} "Sefa")["Sefa"]?    -- some 0
#eval (addDuelist tally "Sefa")["Sefa"]? -- some 6
```

## 2. Read out a score

Define `tallyLine`, a function with two parameters:

1. the tally,
2. the name of a duelist.

It returns the line to read out: `"<name>: <points>"`, or `"<name>: no duels"` if the name is not on the tally.

```lean
#eval tallyLine tally "Sefa"  -- "Sefa: 6"
#eval tallyLine tally "Brann" -- "Brann: no duels"
```

## 3. Record a duel

In a duel, the challenger and the defender ask each other the same number of riddles.
Whoever solves more riddles wins the duel, which is worth `3` points.
When both solve the same number, each of them gets `1` point, and losing a duel is worth nothing.

Define `recordDuel`, a function with five parameters:

1. the tally,
2. the name of the challenger,
3. the name of the defender,
4. the number of riddles that the challenger solved,
5. the number of riddles that the defender solved.

It returns the tally with the points of the duel added.
A duelist who was not on the tally yet is added.

```lean
#eval (recordDuel tally "Sefa" "Varro" 2 1)["Sefa"]?  -- some 9
#eval (recordDuel tally "Sefa" "Varro" 0 0)["Varro"]? -- some 2
```

## 4. Count all points

Define `totalPoints`, a function that takes the tally.
It returns the total number of points of all duelists.

```lean
#eval totalPoints tally -- 7
#eval totalPoints {}    -- 0
```
