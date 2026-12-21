# Instructions

The guardian is in no hurry, and neither is Sefa, who writes down every riddle before she lets anyone answer one.
To pass the time, Tobin shakes a leather cup that has crossed every desert with him: it holds two bone dice with eight faces, numbered `1` to `8`, and a pebble for each of you with a name scratched into it.
The dice are for a caravan game, and the pebbles are lots, which will decide who faces the guardian first.

A die or a lot that has to give the same result twice is no use in a game, and all the use in a test.
So the first four functions take a generator, and the tests replay it: each function has to use the generator exactly as its task says.

## 1. Roll the dice

Define `rollTotal`, a function that takes a generator.
It rolls the first die, then the second, each with one call of `randNat` for a number from `1` to `8`.
It returns the total of the two dice, together with the generator that is left after the second roll.

```lean
#eval (rollTotal (mkStdGen 42)).1 -- 12
#eval (rollTotal (mkStdGen 7)).1  -- 5
```

## 2. Roll many dice

Define `rollMany`, a function with two parameters:

1. the number of dice to roll,
2. a generator.

It rolls that many dice, one after another, as in task 1.
It returns the rolls in the order in which they were made, together with the generator that is left after the last roll.

```lean
#eval (rollMany 5 (mkStdGen 42)).1   -- [6, 6, 4, 1, 3]
#eval (rollMany 4 (mkStdGen 2024)).1 -- [2, 5, 1, 5]
```

## 3. Draw a lot

Define `drawLot`, a function with two parameters:

1. the names in the cup,
2. a generator.

It draws one name, and every name in the cup must be as likely as any other.
To do so, it picks a position in the list with one call of `randNat`, where the first name has the position `0`.
It returns the name that was drawn and the names that are left in the cup, in their old order, together with the generator that is left.
For an empty cup, it returns `none`, together with the generator that it was given.

```lean
#eval (drawLot ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 2024)).1
-- some ("Brann", ["Tobin", "Sefa", "you"])
#eval (drawLot [] (mkStdGen 2024)).1
-- none
```

## 4. Draw every lot

Define `drawingOrder`, a function with two parameters:

1. the names in the cup,
2. a generator.

It draws a lot as in task 3, then a lot from the names that are left, and so on until the cup is empty.
It returns the names in the order in which they were drawn, together with the generator that is left after the last draw.

```lean
#eval (drawingOrder ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 2024)).1
-- ["Brann", "you", "Tobin", "Sefa"]
#eval (drawingOrder ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 31337)).1
-- ["you", "Sefa", "Brann", "Tobin"]
```

## 5. Play a game again

Brann lost the last game, and claims that he could have won it.
Tobin offers to roll it again, exactly as it was.

Define `replay`, a function with two parameters:

1. the seed of a game,
2. the number of dice that the game rolled.

It returns an `IO` action that sets the seed of the program's own random numbers, then rolls that many dice, each with `IO.rand` for a number from `1` to `8`.
The action returns the rolls in order.

```lean
#eval replay 42 5 -- [6, 6, 4, 1, 3]
#eval replay 7 3  -- [4, 1, 4]
```
