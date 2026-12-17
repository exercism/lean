# Instructions

One crossing is left: a bridge of glass over the well of the Arbiter, which bears no more than `130` stone.
Its guardian is a scale.
Every traveler steps on it with their pack, and only a weight that the bridge can bear counts as a load:

```lean
abbrev Load := { n : Nat // n ≤ 130 }
```

## 1. Weigh a traveler

Define `mkLoad`, a function that takes a weight in stone.
It returns the weight as a `Load`, or `none` if it is larger than `130`.

```lean
#eval mkLoad 30  -- some 30
#eval mkLoad 200 -- none
```

## 2. Spot a heavy load

A load of at least `18` stone is a heavy load.

Define `isHeavy`, a function that takes a load.
It returns whether the load is heavy.

```lean
#eval isHeavy ⟨30, by decide⟩ -- true
#eval isHeavy ⟨16, by decide⟩ -- false
```

## 3. Add a stone

Sefa will not leave a single scroll behind, and every armful of them adds a stone to her pack.

Define `addStone`, a function that takes a load.
It returns the load with one more stone, or `none` if that would be larger than `130`.

```lean
#eval addStone ⟨30, by decide⟩  -- some 31
#eval addStone ⟨130, by decide⟩ -- none
```

## 4. Send the heavy ones alone

A heavy load crosses alone, and a weight that is not a load does not cross at all.

Define `sendAlone`, a function that takes a list of travelers, each a pair of a name and the weight that the scale showed.
It returns the names of the travelers whose weight is a heavy load, in the same order.

```lean
#eval sendAlone [("Tobin", 30), ("Sefa", 16), ("automaton", 250), ("Varro", 18)] -- ["Tobin", "Varro"]
#eval sendAlone []                                                               -- []
```

## 5. Pay the toll

The exercise file already defines `tolls`, a `Vector Nat 131` with the toll for every load, from `0` to `130` stone.

Define `toll`, a function that takes a load.
It returns the toll for that load, read from `tolls`.
Because a `Load` is never larger than `130`, the lookup cannot fail, so the result is a plain `Nat`, not an `Option`.

```lean
#eval toll ⟨30, by decide⟩ -- 20
#eval toll ⟨70, by decide⟩ -- 5
```
