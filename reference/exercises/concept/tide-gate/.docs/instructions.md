# Instructions

A stair leads down from the star hall to a passage that the marsh floods twice a day.
The Builders put a gate across it, and a lantern above the gate that shows red, amber or green.
Sefa has watched it for weeks, and has worked out its rules.

## 1. Define the colors

Define a type `Lantern`, with the constructors `red`, `amber` and `green`.
The tests show values of the type and compare them with `==`, so the type needs `deriving Repr, BEq`.
Name it exactly `Lantern`, and define it above the functions that use it: Lean does not report a misspelled or misplaced type name as unknown, but quietly treats it as a type variable, and the errors then appear in other places.

```lean
#eval Lantern.red                  -- TideGate.Lantern.red
#eval Lantern.green == Lantern.red -- false
```

## 2. Change the lantern

The lantern changes from green to amber, from amber to red, and from red back to green.

Define `next`, a function that takes a color.
It returns the color that comes after it.

```lean
#eval next Lantern.green -- TideGate.Lantern.amber
#eval next Lantern.red   -- TideGate.Lantern.green
```

## 3. Decide who can pass

The gate only opens to travelers when the lantern is green.
A traveler who holds a Builders' token can pass whatever the color of the lantern.

Define `canPass`, a function with two parameters: a color, and whether the traveler holds a token.
It returns whether the traveler can pass.

```lean
#eval canPass Lantern.green false -- true
#eval canPass Lantern.red false   -- false
#eval canPass Lantern.red true    -- true
```

## 4. Time each color

Sefa counted in heartbeats how long each color stays lit:

| color | in calm weather | in a storm |
| ----- | --------------- | ---------- |
| red   | `30`            | `20`       |
| amber | `5`             | `5`        |
| green | `45`            | `60`       |

Define `duration`, a function with two parameters: a color, and whether a storm is blowing.
It returns how many heartbeats the color stays lit.

```lean
#eval duration Lantern.green false -- 45
#eval duration Lantern.green true  -- 60
```

## 5. Time a full cycle

A full cycle shows each color once.

Define `cycleTime`, a function that takes whether a storm is blowing.
It returns how many heartbeats a full cycle takes.

```lean
#eval cycleTime false -- 80
#eval cycleTime true  -- 85
```
