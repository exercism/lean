# Instructions

The landing in front of the vault door has no daylight, and the crew may be here for days.
In its wall, the Builders left a cistern of lamp oil, with a brass tap and a gauge that still works.
All four of you fill your lamps from it, so the cistern has to keep its own count: whatever one of you draws is gone for the others.

The exercise file already defines the cistern:

```lean
structure Cistern where
  capacity : Nat
  level : IO.Ref Nat
```

`capacity` is the number of measures of oil that the cistern holds when it is full.
`level` is a ref with the number of measures that are in it now.

## 1. Build a cistern

Define `Cistern.new`, a function that takes a capacity.
It returns an `IO` action that returns a new cistern with that capacity, filled to the brim.

```lean
#eval do
  let cistern ← Cistern.new 50
  cistern.level.get
-- 50
#eval do
  let cistern ← Cistern.new 50
  return cistern.capacity
-- 50
```

## 2. Draw oil

Define `Cistern.draw`, a function with two parameters:

1. a cistern,
2. the measures of oil that someone asks for.

It returns an `IO` action that takes the oil out of the cistern, and returns how many measures came out.
A cistern that holds less than what is asked for gives all it has.

```lean
#eval do
  let cistern ← Cistern.new 50
  cistern.draw 20
-- 20
#eval do
  let cistern ← Cistern.new 50
  let _ ← cistern.draw 20
  let _ ← cistern.draw 20
  cistern.draw 20
-- 10
```

## 3. Refill the cistern

Define `Cistern.refill`, a function that takes a cistern.
It returns an `IO` action that fills the cistern to the brim, and returns how many measures went in.

```lean
#eval do
  let cistern ← Cistern.new 50
  let _ ← cistern.draw 35
  cistern.refill
-- 35
#eval do
  let cistern ← Cistern.new 50
  cistern.refill
-- 0
```

## 4. Fill the lamps

Define `fillLamps`, a function with two parameters:

1. a cistern,
2. a list of lamps, each given by the measures of oil that it needs.

It returns an `IO` action that goes through the lamps in order.
A lamp is filled from the cistern when the cistern holds enough oil to fill it completely, and is skipped otherwise.
The action returns how many lamps were filled.

```lean
#eval do
  let cistern ← Cistern.new 10
  fillLamps cistern [4, 4, 4, 2]
-- 3
#eval do
  let cistern ← Cistern.new 10
  let _ ← fillLamps cistern [4, 4, 4, 2]
  cistern.level.get
-- 0
```

## 5. Count the visits

Brann wants to know how often the tap is used, and fits it with a tally of the kind that Tobin carries.

Define `newTally`, an `IO` action that returns a tally.
A tally is an action too: it returns `1` the first time it runs, `2` the second time, and so on.
Every tally counts on its own.

```lean
#eval do
  let tally ← newTally
  let _ ← tally
  let _ ← tally
  tally
-- 3
#eval do
  let tally ← newTally
  let _ ← tally
  let other ← newTally
  other
-- 1
```
