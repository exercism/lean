# Instructions

Ilva would have drawn a plan of the ruin before going any deeper, and so do you.
Every chamber of the outer ruins has one of three shapes:

- a rectangle, with a width and a length,
- a square, with the length of its side,
- an L-shape: a square with a smaller square walled off in one corner, given by the side of the outer square and the side of the walled-off square.

All lengths are in whole meters.

## 1. Define the chambers

Define a type `Chamber`, with three constructors:

- `rectangle`, with two `Nat`s, the width and the length,
- `square`, with one `Nat`, the side,
- `lShape`, with two `Nat`s, the side of the outer square and the side of the walled-off square.

The tests show values of the type and compare them with `==`, so the type needs `deriving Repr, BEq`.
Name it exactly `Chamber`, and define it above the functions that use it: Lean does not report a misspelled or misplaced type name as unknown, but quietly treats it as a type variable, and the errors then appear in other places.

```lean
#eval Chamber.square 3 -- RuinChambers.Chamber.square 3
#eval Chamber.rectangle 2 5 == Chamber.rectangle 2 5 -- true
```

## 2. Calculate the area

Define `area`, a function that takes a chamber.
It returns the chamber's floor area in square meters.

```lean
#eval area (Chamber.rectangle 2 5) -- 10
#eval area (Chamber.lShape 4 1)    -- 15
```

## 3. Calculate the wall length

Sefa wants to copy the inscriptions, which run along every wall of a chamber.
The walls of an L-shape are together exactly as long as the walls of its outer square.

Define `wallLength`, a function that takes a chamber.
It returns the total length of the chamber's walls in meters.

```lean
#eval wallLength (Chamber.rectangle 2 5) -- 14
#eval wallLength (Chamber.lShape 4 1)    -- 16
```

## 4. Rescale a chamber

Sefa's older plans are drawn in Builders' paces.
To turn one into another unit, every length of a chamber is multiplied by the same factor.

Define `rescale`, a function with two parameters: a chamber and a factor.
It returns the rescaled chamber, which has the same shape.

```lean
#eval rescale (Chamber.square 3) 2   -- RuinChambers.Chamber.square 6
#eval rescale (Chamber.lShape 4 1) 3 -- RuinChambers.Chamber.lShape 12 3
```

## 5. Pick the larger chamber

The expedition needs a place to camp.

Define `largerChamber`, a function that takes two chambers.
It returns the chamber with the larger area, or the first chamber when both areas are equal.

```lean
#eval largerChamber (Chamber.square 3) (Chamber.rectangle 2 5) -- RuinChambers.Chamber.rectangle 2 5
#eval largerChamber (Chamber.square 4) (Chamber.rectangle 2 8) -- RuinChambers.Chamber.square 4
```
