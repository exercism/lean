# Instructions

You are building a small arcade game, in which sprites move around a grid.
Positions and velocities are both 2D vectors, with whole-number coordinates:

```lean
structure Vec2 where
  x : Int
  y : Int
  deriving Repr, BEq
```

## 1. Add and subtract vectors

Define instances of `Add` and `Sub` for `Vec2`.
Vectors are added and subtracted coordinate by coordinate.

```lean
#eval ({ x := 1, y := 2 } : Vec2) + { x := 3, y := -1 } -- { x := 4, y := 1 }
#eval ({ x := 1, y := 2 } : Vec2) - { x := 3, y := -1 } -- { x := -2, y := 3 }
```

## 2. Flip a vector

Define an instance of `Neg` for `Vec2`.
`-v` points in the opposite direction of `v`.

```lean
#eval -({ x := 4, y := -2 } : Vec2) -- { x := -4, y := 2 }
```

## 3. Scale a vector

Define an instance of `HMul Nat Vec2 Vec2`.
Multiplying a vector by a number multiplies both coordinates.

```lean
#eval 3 * ({ x := 2, y := -1 } : Vec2) -- { x := 6, y := -3 }
#eval 0 * ({ x := 2, y := -1 } : Vec2) -- { x := 0, y := 0 }
```

## 4. Write the zero vector as `0`

Define an instance of `OfNat Vec2 0`, so that `0` means the vector with both coordinates `0`.

```lean
#eval (0 : Vec2)                      -- { x := 0, y := 0 }
#eval ({ x := 5, y := 7 } : Vec2) + 0 -- { x := 5, y := 7 }
```

## 5. Plot a trajectory

Define `trajectory`, a function with three parameters:

1. a starting position,
2. a velocity, added to the position at every step,
3. a number of steps.

It returns the list of positions, from the start to the position after the last step.

```lean
#eval trajectory { x := 0, y := 0 } { x := 1, y := 2 } 3
-- [{ x := 0, y := 0 }, { x := 1, y := 2 }, { x := 2, y := 4 }, { x := 3, y := 6 }]
#eval trajectory { x := 5, y := 5 } { x := -1, y := 0 } 0 -- [{ x := 5, y := 5 }]
```

## 6. Measure a distance

On a grid, sprites can only move along the rows and columns.
The distance between two positions is the number of horizontal steps plus the number of vertical steps between them.

Define `distance`, a function that takes two positions.
It returns the distance between them, as a `Nat`.
`Int.natAbs` turns an `Int` into its absolute value, as a `Nat`.

```lean
#eval distance { x := 1, y := 2 } { x := 4, y := -2 } -- 7
#eval distance { x := 3, y := 3 } { x := 3, y := 3 }  -- 0
```
