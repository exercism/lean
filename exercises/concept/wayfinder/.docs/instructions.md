# Instructions

The hoist sets you down in the inner vault, and the vault is not the bottom.
Three ways lead further down from it: a winding stair, a ladder in an air shaft and an old ore chute.
Where they part stands a brass figure with one arm stretched out, the wayfinder of the Builders.
It tries one way after the other and points to the first that is clear, and when none is, it says what blocks each of them.

The exercise file already defines this type:

```lean
inductive Way (α : Type) where
  | clear (value : α)
  | blocked (reasons : List String)
  deriving Repr, BEq
```

A `Way α` is the result of trying a way: a value when the way is clear, or the reasons why it is blocked.

The file also makes `Way` a monad, so that a `do` block stops at the first step that is blocked, and it defines three checks.
You do not have to change any of them.

- `stair` takes the number of steps that are under water, and is blocked by more than `12`, with the reason `"the stair is <steps> steps under water"`.
- `ladder` takes the load of the party, in stone, and is blocked by more than `150`, with the reason `"the ladder will not hold <load> stone"`.
- `chute` takes the rope of the party, in fathoms, and is blocked by less than `40`, with the reason `"the chute takes more than <rope> fathoms of rope"`.

A check that passes returns the name of its way: `"stair"`, `"ladder"` or `"chute"`.

## 1. Read a tally

Each landing on the way down has a waymark cut into its wall, which gives the number of the landing.
The oldest waymarks are tallies: a row of strokes, `|`, one for each landing.

Define `tally`, a function that takes a waymark.
It returns the number of strokes when the mark is a tally: at least one stroke, and nothing but strokes.
State each of the two requirements with `guard`.

```lean
#eval tally "|||" -- some 3
#eval tally "||-" -- none
#eval tally ""    -- none
```

## 2. Read a waymark

Later Builders wrote the number in digits, and a few large landings carry a name instead of a number.
Sefa keeps a list of the names she knows, each with the number of its landing.

Define `readMark`, a function with two parameters:

1. Sefa's list, as pairs of a name and a number,
2. a waymark.

It returns the number of the landing: the mark read as digits, or else as a tally, or else as a name of the list.
When no reading works, it returns `none`.
Do not use `match` or `if`.

```lean
#eval readMark [("Lamp Hall", 7)] "12"        -- some 12
#eval readMark [("Lamp Hall", 7)] "||||"      -- some 4
#eval readMark [("Lamp Hall", 7)] "Lamp Hall" -- some 7
#eval readMark [("Lamp Hall", 7)] "Lamp"      -- none
```

## 3. Teach the wayfinder

Complete the `Alternative` instance for `Way`.

- `failure` is a blocked way that has no reasons.
- `orElse` returns the first way when it is clear.
  When it is not, `orElse` returns the second way if that one is clear, and otherwise a blocked way with the reasons of both, those of the first way first.

```lean
#eval stair 30 <|> ladder 90
-- Wayfinder.Way.clear "ladder"
#eval stair 30 <|> ladder 200
-- Wayfinder.Way.blocked ["the stair is 30 steps under water", "the ladder will not hold 200 stone"]
```

## 4. Find a way down

Define `wayDown`, a function with three parameters:

1. the number of steps of the stair that are under water,
2. the load of the party, in stone,
3. the rope of the party, in fathoms.

The wayfinder tries the stair, then the ladder, then the chute.
`wayDown` returns its advice, `"take the <way>"`, for the first way that is clear, and otherwise every reason, in that order.

```lean
#eval wayDown 30 90 50
-- Wayfinder.Way.clear "take the ladder"
#eval wayDown 30 200 10
-- Wayfinder.Way.blocked ["the stair is 30 steps under water", "the ladder will not hold 200 stone", "the chute takes more than 10 fathoms of rope"]
```

## 5. Try everything

Further down, the ways part again and again, and seldom in threes.

Define `firstOf`, a function that takes a list of tries, for any alternative.
It returns the first try that succeeds, as `<|>` would between them, and it fails when the list is empty.

```lean
#eval firstOf [none, some 3, some 4]           -- some 3
#eval firstOf [stair 30, ladder 200, chute 50] -- Wayfinder.Way.clear "chute"
#eval (firstOf [] : Option Nat)                -- none
```
