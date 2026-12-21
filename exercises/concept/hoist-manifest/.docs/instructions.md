# Instructions

The hoist of the Builders moves for nobody who has not handed in a manifest: who rides, with how many stone of load, and with how many lamps.
The stone clerk on the stair sent a visitor away at the first mistake, and one mistake at a time.
The tallyman of the hoist, a brass figure beside the winch, does better: it reads the whole manifest, and names every fault in it at once.

The exercise file already defines these types:

```lean
inductive Checked (α : Type) where
  | ok (value : α)
  | faults (list : List String)
  deriving Repr, BEq

structure Manifest where
  rider : String
  load : Nat
  lamps : Nat
  deriving Repr, BEq
```

A `Checked α` is the result of a check: a value that passed, or the list of the faults that were found.

The file also defines the tallyman's three checks, which you do not have to change:

- `checkRider` takes a name, and finds the fault `"no rider"` in an empty one,
- `checkLoad` takes a load, and finds the fault `"<load> stone is too heavy"` in a load above `300` stone,
- `checkLamps` takes a number of lamps, and finds the fault `"no lamp"` in `0`.

## 1. Share the cage

Two riders may share the cage, but each of them is weighed first, and a load that has not been weighed yet is `none`.

Define `sharedLoad`, a function that takes the loads of two riders, each an `Option Nat`.
It returns the load of both together, or `none` when one of them is not known.
Do not use `match`, `if let` or `do`.

```lean
#eval sharedLoad (some 120) (some 95) -- some 215
#eval sharedLoad (some 120) none      -- none
```

## 2. Teach the tallyman

Complete the `Applicative` instance for `Checked`.

- `pure` returns its value as one that passed.
- `seq` applies a checked function to a checked value.
  When both passed, the result is the function applied to the value, and it passed too.
  Otherwise, the result holds every fault of both, with those of the function first.

```lean
#eval (· + ·) <$> checkLoad 100 <*> checkLamps 2
-- HoistManifest.Checked.ok 102
#eval (· + ·) <$> checkLoad 400 <*> checkLamps 0
-- HoistManifest.Checked.faults ["400 stone is too heavy", "no lamp"]
```

## 3. Check a manifest

Define `checkManifest`, a function with three parameters:

1. the name of the rider,
2. the load, in stone,
3. the number of lamps.

It returns the manifest when all three pass their checks, and otherwise every fault, in the order of the parameters.

```lean
#eval checkManifest "Sefa" 110 2
-- HoistManifest.Checked.ok { rider := "Sefa", load := 110, lamps := 2 }
#eval checkManifest "" 450 0
-- HoistManifest.Checked.faults ["no rider", "450 stone is too heavy", "no lamp"]
```

## 4. Check the crew

Define `checkCrew`, a function that takes a list of entries, each a triple of a rider's name, a load and a number of lamps.
It returns the manifests of all entries when every entry passes, and otherwise every fault of every entry, in order.

```lean
#eval checkCrew [("Sefa", 110, 2), ("Tobin", 140, 1)]
-- HoistManifest.Checked.ok [{ rider := "Sefa", load := 110, lamps := 2 }, { rider := "Tobin", load := 140, lamps := 1 }]
#eval checkCrew [("Sefa", 110, 0), ("", 140, 1), ("Brann", 310, 0)]
-- HoistManifest.Checked.faults ["no lamp", "no rider", "310 stone is too heavy", "no lamp"]
```
