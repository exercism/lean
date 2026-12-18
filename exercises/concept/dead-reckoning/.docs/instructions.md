# Instructions

Beyond the chests, the stacks of the archive begin: shelves in every direction, on a floor that is laid out as a grid.
After Tobin has lost his way twice, you take over with pencil and paper.
You navigate by dead reckoning, in which positions and strides are both vectors with whole-number coordinates:

```lean
structure Vec2 where
  x : Int
  y : Int
  deriving Repr, BEq
```

## 1. Write the starting point as `0`

Define an instance of `OfNat Vec2 0`, so that `0` means the vector with both coordinates `0`.
The exercise file has no instance to fill in for this one: write it yourself.

```lean
#eval (0 : Vec2)   -- { x := 0, y := 0 }
#eval (0 : Vec2).y -- 0
```

## 2. Add and subtract vectors

Complete the instances of `Add` and `Sub` for `Vec2` in the exercise file.
Vectors are added and subtracted coordinate by coordinate.

```lean
#eval ({ x := 1, y := 2 } : Vec2) + { x := 3, y := -1 } -- { x := 4, y := 1 }
#eval ({ x := 1, y := 2 } : Vec2) - { x := 3, y := -1 } -- { x := -2, y := 3 }
#eval ({ x := 5, y := 7 } : Vec2) + 0                   -- { x := 5, y := 7 }
```

## 3. Turn a vector around

Complete the instance of `Neg` for `Vec2`.
`-v` points in the opposite direction of `v`: it is the stride that takes you back.

```lean
#eval -({ x := 4, y := -2 } : Vec2) -- { x := -4, y := 2 }
#eval -(0 : Vec2)                   -- { x := 0, y := 0 }
```

## 4. Repeat a stride

Complete the instance of `HMul Nat Vec2 Vec2`.
Multiplying a vector by a number multiplies both coordinates.

```lean
#eval 3 * ({ x := 2, y := -1 } : Vec2) -- { x := 6, y := -3 }
#eval 0 * ({ x := 2, y := -1 } : Vec2) -- { x := 0, y := 0 }
```

## 5. Plot a course

Define `course`, a function with three parameters:

1. a starting position,
2. a stride, which is added to the position again and again,
3. a number of strides.

It returns the list of positions, from the start to the position after the last stride.

```lean
#eval course { x := 0, y := 0 } { x := 1, y := 2 } 3
-- [{ x := 0, y := 0 }, { x := 1, y := 2 }, { x := 2, y := 4 }, { x := 3, y := 6 }]
#eval course { x := 5, y := 5 } { x := -1, y := 0 } 0 -- [{ x := 5, y := 5 }]
```

## 6. Measure a distance

Between the shelves, you can only walk along the rows and the columns of the grid.
The distance between two positions is the number of steps along the rows plus the number of steps along the columns that lie between them.

Define `distance`, a function that takes two positions.
It returns the distance between them, as a `Nat`.

```lean
#eval distance { x := 1, y := 2 } { x := 4, y := -2 } -- 7
#eval distance { x := 3, y := 3 } { x := 3, y := 3 }  -- 0
```
