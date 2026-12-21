# Instructions

A railway of the Builders does not let a train leave on its own word.
Where the rails enter the hill stands a signal box, and its brass arm lies across the track until the box has weighed the train and found it fit for the bridge beyond.
Brann copied the rules of the box from a worn plate, by candlelight and in a hurry, and the arm has not moved since: there are mistakes in his copy.

The exercise file holds the copy.
It compiles, but four of its functions give wrong answers.
For each of them, find out what it does now, and repair it.

A train is a list of the weights of its carts in stone, with the cart behind the engine first.
The engine weighs `40` stone, which the file calls `engineWeight`.

The commands of this concept show their answers in an editor that runs Lean.
The online editor shows only the results of the tests, and reports a `#guard` that fails as an error.

## 1. Weigh the train

`trainWeight` takes the carts of a train.
It should return the weight of the whole train: the engine and every cart.

```lean
#eval trainWeight [10, 20] -- 70
#eval trainWeight []       -- 40
```

## 2. Number the carts

`cartLabels` takes the carts of a train.
It should return a label for every cart, and number the carts from `1`.
It leaves the work to the helper `labelsFrom`, which takes the number of the first cart.

```lean
#eval cartLabels [10, 20] -- ["cart 1: 10 stone", "cart 2: 20 stone"]
#eval cartLabels []       -- []
```

## 3. Find the tail lamp

The last cart of a train carries its tail lamp.
When a train has no carts, the engine carries the lamp itself.
`lampWeight` takes the carts of a train, and should return the weight of whatever carries the lamp.

```lean
#eval lampWeight [10, 20, 30] -- 30
#eval lampWeight []           -- 40
```

## 4. Set the signal

`signal` has two parameters:

1. the weight that the bridge can bear, in stone,
2. the carts of a train.

It should return `"clear"` when the bridge bears the whole train, and `"halt"` when it does not.
A bridge bears a train that weighs exactly as much as its limit.
The helper `bears` is copied correctly.

```lean
#eval signal 100 [10, 20] -- "clear"
#eval signal 60 [10, 20]  -- "halt"
```
