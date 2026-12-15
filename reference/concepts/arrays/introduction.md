# Introduction

An array is a sequence of values of the same type, like a list.
Unlike a list, an array can reach any of its elements directly, without walking from the start.

## Creating arrays

An array literal starts with `#`.
The type of an array of numbers is `Array Nat`.

```lean
def scores : Array Nat := #[12, 7, 30, 18]

#eval scores.size -- 4
```

## Reading elements

Positions, called indices, start at `0`.
`xs[i]?` returns the element wrapped in `some`, or `none` when the index is too large.

```lean
#eval scores[0]? -- some 12
#eval scores[9]? -- none
```

`xs[i]!` returns the element itself.
If the index is too large, the program panics: it reports an error and goes on with a default value.
Use it only when you are sure that the index is valid.

```lean
#eval scores[2]! -- 30
```

## Changing arrays

Like every value in Lean, an array is immutable.
Functions that change an array return a new array.

```lean
#eval scores.push 25           -- #[12, 7, 30, 18, 25]
#eval scores.pop               -- #[12, 7, 30]
#eval scores.set! 1 10         -- #[12, 10, 30, 18]
#eval scores.modify 1 (· * 2)  -- #[12, 14, 30, 18]
```

`set!` panics when the index is too large, and `modify` does nothing.

When the old array is not used anywhere else, Lean changes it in place instead of copying it.
This makes arrays fast for code that updates values one after another.

## Arrays and lists

Many list functions also exist for arrays.

```lean
#eval scores.map (· + 1)                -- #[13, 8, 31, 19]
#eval scores.filter (· > 10)            -- #[12, 30, 18]
#eval scores.foldl (fun a b => a + b) 0 -- 67
#eval scores.contains 7                 -- true
```

`toList` and `toArray` convert between the two.

```lean
#eval scores.toList  -- [12, 7, 30, 18]
#eval [1, 2].toArray -- #[1, 2]
```

## Loops over arrays

A `for` loop can go over the elements of an array, or over its indices.

```lean
def highestIndex (xs : Array Nat) : Nat := Id.run do
  let mut best := 0
  for i in 0...xs.size do
    if xs[i]! > xs[best]! then best := i
  return best

#eval highestIndex scores -- 2
```

## Lists or arrays?

Lists are best when you build values from the front and take them apart with pattern matching.
Arrays are best when you need the size quickly, read positions directly, or add values at the end.
