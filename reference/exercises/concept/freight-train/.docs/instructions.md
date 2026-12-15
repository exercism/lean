# Instructions

You work at a train yard, where freight trains are put together.
A train is a list of wagons, with the engine's wagon first.

The exercise file already defines a `Wagon` structure:

```lean
structure Wagon where
  cargo : String   -- what the wagon carries
  tons : Nat       -- the weight of the wagon
  hazardous : Bool -- whether the cargo is dangerous
  deriving Repr, BEq
```

In this exercise, write every function with recursion, without using the functions of `List` that already do the work.

## 1. Count the wagons

Define `wagonCount`, a function that takes a train.
It returns the number of wagons in the train.

```lean
#eval wagonCount [⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩] -- 2
#eval wagonCount []                                       -- 0
```

## 2. Weigh the train

Define `totalWeight`, a function that takes a train.
It returns the total weight of its wagons, in tons.

```lean
#eval totalWeight [⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩] -- 140
#eval totalWeight []                                       -- 0
```

## 3. Check for dangerous cargo

Define `hasHazard`, a function that takes a train.
It returns `true` when at least one wagon carries dangerous cargo.

```lean
#eval hasHazard [⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩] -- true
#eval hasHazard [⟨"coal", 60, false⟩]                    -- false
```

## 4. Find the heaviest wagon

Define `heaviest`, a function that takes a train.
It returns the weight of its heaviest wagon, or `none` for a train without wagons.

```lean
#eval heaviest [⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩, ⟨"wood", 30, false⟩] -- some 80
#eval heaviest []                                                            -- none
```

## 5. Add wagons

Define `addWagons`, a function with three parameters: a number of wagons, a wagon, and a train.
It returns the train with that many copies of the wagon added to its front.

```lean
#eval addWagons 2 ⟨"sand", 50, false⟩ [⟨"coal", 60, false⟩]
-- [{ cargo := "sand", tons := 50, hazardous := false },
--  { cargo := "sand", tons := 50, hazardous := false },
--  { cargo := "coal", tons := 60, hazardous := false }]
#eval addWagons 0 ⟨"sand", 50, false⟩ [⟨"coal", 60, false⟩]
-- [{ cargo := "coal", tons := 60, hazardous := false }]
```
