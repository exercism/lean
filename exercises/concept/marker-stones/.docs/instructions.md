# Instructions

The race is run, and the guild's law has one more demand: the course of a race must be put on record before either crew moves on.
The Builders set marker stones along the tunnel from the camp to the inner gate, each with a name carved into it, and you pace out how far every stone stands from the camp.
The record is a `Std.TreeMap Nat String`, from the distance of a stone in paces to the name carved on it.

The examples below use this record:

```lean
def stones : Std.TreeMap Nat String :=
  Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")]
```

## 1. Record a stone

Define `addStone`, a function with three parameters:

1. the record,
2. the distance of a stone from the camp, in paces,
3. the name carved on the stone.

It returns the record with that stone added.
Some carvings are worn, and Tobin and Sefa do not always read them alike.
When the record already has a stone at that distance, its entry keeps the name it has, followed by `" or "` and the new name.

```lean
#eval (addStone stones 300 "Lamp").toList
-- [(120, "Anvil"), (300, "Lamp"), (450, "Well"), (700, "Fork"), (980, "Fork")]
#eval (addStone stones 450 "Wall").toList
-- [(120, "Anvil"), (450, "Well or Wall"), (700, "Fork"), (980, "Fork")]
```

## 2. Write out the route

Define `route`, a function that takes the record.
It returns the route as a text: every stone in the order in which a runner passes it, written as `"<paces>: <name>"`, with `", "` between the stones.

```lean
#eval route stones -- "120: Anvil, 450: Well, 700: Fork, 980: Fork"
#eval route {}     -- ""
```

## 3. Find the last stone

Define `lastPassed`, a function with two parameters:

1. the record,
2. how far a runner is from the camp, in paces.

It returns the stone that the runner passed last, written as `"<name>, <n> paces back"`, where `<n>` is the distance from that stone to the runner.
A runner who stands at a stone has passed it.
For a runner who has not reached the first stone, it returns `"no stone yet"`.

```lean
#eval lastPassed stones 500 -- "Well, 50 paces back"
#eval lastPassed stones 100 -- "no stone yet"
```

## 4. Find the longest stretch

Define `longestStretch`, a function that takes the record.
It returns the longest distance between two stones that stand next to each other along the tunnel, in paces.
A record with fewer than two stones has no stretch, and the answer is `0`.

```lean
#eval longestStretch stones -- 330
#eval longestStretch {}     -- 0
```

## 5. List the names

The Builders used some names more than once.
Define `carvedNames`, a function that takes the record.
It returns the names on the stones in alphabetical order, each name once.

```lean
#eval carvedNames stones -- ["Anvil", "Fork", "Well"]
#eval carvedNames {}     -- []
```
