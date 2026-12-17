# Instructions

The archive is not dead: lanterns light up when someone walks by, and chimes ring the hours in rooms that nobody has entered for centuries.
Sefa works out that all these relics draw on one store of sparks under the floor, and that the store is running low.
You keep account of it.
Every kind of relic must provide two things: a label, and how many sparks it draws right now.

```lean
class Relic (α : Type) where
  label : α → String
  draw : α → Nat

structure Lantern where
  maker : String
  facets : Nat
  lit : Bool

structure Chime where
  room : String
  volume : Nat
```

Some examples below use these chimes:

```lean
def gate : Chime := { room := "Gate", volume := 25 }
def hall : Chime := { room := "Hall", volume := 90 }
```

## 1. Account for a lantern

Define an instance of `Relic` for `Lantern`.
The exercise file has no instance to fill in for this one: write it yourself.

- The label is the maker followed by `" lantern"`.
- A lantern that is lit draws `2` sparks for each of its facets, and a lantern that is dark draws `1` spark.

```lean
#eval Relic.label ({ maker := "Sola", facets := 50, lit := true } : Lantern) -- "Sola lantern"
#eval Relic.draw ({ maker := "Sola", facets := 50, lit := true } : Lantern)  -- 100
#eval Relic.draw ({ maker := "Sola", facets := 50, lit := false } : Lantern) -- 1
```

## 2. Account for a chime

Complete the instance of `Relic` for `Chime` in the exercise file.

- The label is the room followed by `" chime"`.
- A chime draws `5` sparks, plus `1` spark for every full `10` steps of volume.

```lean
#eval Relic.label gate -- "Gate chime"
#eval Relic.draw gate  -- 7
```

## 3. Add up the draw

Define `totalDraw`, a function that takes a list of relics of any one type with a `Relic` instance.
It returns how many sparks they draw together.

```lean
#eval totalDraw [gate, { room := "Hall", volume := 0 }] -- 12
#eval totalDraw ([] : List Lantern)                     -- 0
```

## 4. Write a status line

Define `statusLine`, a function that takes a relic of any type with a `Relic` instance.
It returns its label, a colon, a space, and its draw followed by `" sparks"`.

```lean
#eval statusLine ({ maker := "Sola", facets := 50, lit := true } : Lantern) -- "Sola lantern: 100 sparks"
#eval statusLine hall                                                       -- "Hall chime: 14 sparks"
```

## 5. Find the relic that draws the most

Define `mostDraw`, a function that takes a list of relics of any one type with a `Relic` instance.
It returns the label of the relic that draws the most sparks, or `none` if the list is empty.
If several relics draw the same, highest number of sparks, it returns the first of them.

```lean
#eval mostDraw [gate, hall]      -- some "Hall chime"
#eval mostDraw ([] : List Chime) -- none
```
