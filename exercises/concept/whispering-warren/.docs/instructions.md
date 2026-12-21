# Instructions

Below the forking cave, the passages of the Builders stop following any rule.
A chamber here may have no passage leading on, or five, and no two passages are of the same length.
Sound carries strangely in it, so Sefa calls it the whispering warren, and Tobin will not let anyone go in before it is drawn.

## 1. Draw the warren

A chamber leads to passages, and a passage leads to a chamber.
Define the types `Chamber` and `Passage`, each with a single constructor `mk`:

- a `Chamber` has a name (a `String`) and its exits (a list of passages),
- a `Passage` has a length in paces (a `Nat`) and the chamber that it leads to.

For example, the Hub has two exits: a passage of `30` paces to the Nook, and one of `12` paces to the Gallery, which leads on to the Sump and the Vent.

```lean
def warren : Chamber :=
  .mk "Hub" [
    .mk 30 (.mk "Nook" []),
    .mk 12 (.mk "Gallery" [.mk 40 (.mk "Sump" []), .mk 5 (.mk "Vent" [])])]
```

## 2. Listen to the echoes

Before he enters a passage, Tobin calls into it, and the warren throws the sound back and forth between its walls.
A call is heard as `"Ho!"`, and is followed by an echo that is one weaker.
An echo is heard as `"ho"`, and is followed by a call that is one weaker.
A call or an echo of strength `0` is not heard at all.

Define `call` and `echo`, two functions that take a strength.
Each returns everything that is heard, in order.

```lean
#eval call 3 -- ["Ho!", "ho", "Ho!"]
#eval echo 2 -- ["ho", "Ho!"]
```

## 3. Count the chambers

Define `chamberCount`, a function that takes a chamber.
It returns how many chambers the warren has from there on, counting the chamber itself.

```lean
#eval chamberCount warren           -- 5
#eval chamberCount (.mk "Nook" []) -- 1
```

## 4. Measure the longest way

Define `farthest`, a function that takes a chamber.
It returns the distance in paces from that chamber to the chamber that is farthest from it.

```lean
#eval farthest warren           -- 52
#eval farthest (.mk "Nook" []) -- 0
```

## 5. Find the dead ends

Define `deadEnds`, a function that takes a chamber.
It returns the names of all chambers from there on that have no exits, in the order of the exits.

```lean
#eval deadEnds warren           -- ["Nook", "Sump", "Vent"]
#eval deadEnds (.mk "Nook" []) -- ["Nook"]
```
