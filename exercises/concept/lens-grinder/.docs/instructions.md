# Instructions

Some pages of Ilva's journal look blank.
Brann, a clockmaker who lodges at the Sleeping Griffin, holds one up to the lamp and laughs: the ink is there, but it only shows through a lens made the way the Builders made theirs.
Ilva must have owned one: you remember the lens case on her desk, and that it was empty.
He can grind one, if you keep his bench in order.

Every blank of glass has a clarity, a whole number, and every step at the bench changes it.
The exercise file already defines the four steps, as functions from the old clarity to the new one:

- `grind` doubles the clarity,
- `polish` adds `3`,
- `tint` multiplies it by `10`,
- `mount` adds `1`.

At the bench, the steps always come in this order: grind, polish, tint, mount.

## 1. Combine two steps

Some blanks arrive already ground, and only need polishing and tinting.

Define `polishAndTint`, a function from a clarity to a clarity.
It polishes the blank, and then tints it.
Use composition, without naming the blank.

```lean
#eval polishAndTint 4 -- 70
#eval polishAndTint 0 -- 30
```

## 2. Run the full bench

Define `fullBench`, a function that takes the clarity of a blank.
It returns the clarity after the blank has gone through all four steps, in order.

```lean
#eval fullBench 4 -- 111
#eval fullBench 0 -- 31
```

## 3. Add a special step

For a Builders' lens, Brann adds one extra step of his own, between tinting and mounting.

Define `customBench`, a function that takes the extra step.
It returns the whole bench with the extra step in place, as a single function from a clarity to a clarity.

```lean
#eval customBench (· + 5) 4 -- 116
#eval customBench (· * 2) 0 -- 61
```

## 4. Test the lens

The hidden ink shows through a finished lens only when its final clarity is divisible by `3`.

Define `showsInk`, a function that takes the clarity of a blank.
It returns `true` when the blank, after the full bench, makes a lens that shows the ink.

```lean
#eval showsInk 4 -- true
#eval showsInk 5 -- false
```
