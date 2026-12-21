# About

An **array** is a sequence of values of the same type, like a list.
Unlike a list, an array can reach any of its elements directly, without walking from the start.

If you come from Python or JavaScript, the array is the collection that you know: what those languages call a list or an array is stored like a Lean `Array`.
A Lean `List` is the unusual one, a chain that is made for taking apart from the front.

## Creating arrays

An array literal starts with `#`.
The type of an array of numbers is `Array Nat`.

```lean
def scores : Array Nat := #[12, 7, 30, 18]

#eval scores.size -- 4
```

Note that the function is `size`, where a list has `length`.

## Reading elements

Positions, called **indices**, start at `0`.
An index may be too large, and Lean offers two ways to deal with that.

`xs[i]?` returns an option: the element wrapped in `some`, or `none` when the index is too large.

```lean
#eval scores[0]? -- some 12
#eval scores[9]? -- none
```

`xs[i]!` returns the element itself.
If the index is too large, the program **panics**: it reports an error, and goes on with a default value, such as `0` for a `Nat`.
Use it only when you are sure that the index is valid, as in a loop over the indices of the array.

```lean
#eval scores[2]! -- 30
```

## Changing arrays

Like every value in Lean, an array is immutable.
There is no `scores[1] = 10`: the functions that "change" an array return a new array.

```lean
#eval scores.push 25          -- #[12, 7, 30, 18, 25]
#eval scores.pop              -- #[12, 7, 30]
#eval scores.set! 1 10        -- #[12, 10, 30, 18]
#eval scores.modify 1 (· * 2) -- #[12, 14, 30, 18]
#eval scores                  -- #[12, 7, 30, 18]
```

`push` adds an element at the end, and `pop` removes the last one.
`set!` puts a value at an index, and `modify` applies a function to the element at an index.
When the index is too large, `set!` panics, and `modify` returns the array as it was.

Because the result is a new array, it has to be used: in a loop, write `xs := xs.push x`, with a mutable variable.

~~~~exercism/note
A new array for every change sounds slow, and it is not.
When the old array is not used anywhere else, Lean changes it in place instead of copying it.
So code that updates one array step by step is as fast as in a language with mutable arrays.
~~~~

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
Going over the indices is the way to go when the position matters.

```lean
def highestIndex (xs : Array Nat) : Nat := Id.run do
  let mut best := 0
  for i in 0...xs.size do
    if xs[i]! > xs[best]! then best := i
  return best

#eval highestIndex scores -- 2
```

## Lists or arrays?

| use a list when…                            | use an array when…                |
| ------------------------------------------- | --------------------------------- |
| you take values apart with pattern matching | you read values by their position |
| you add values at the front                 | you add values at the end         |
| you write recursive functions               | you need the size often           |

## A third index notation

`xs[i]`, with no mark after it, is only accepted when Lean can see that the index is valid.
In a loop over `0...xs.size`, Lean cannot see it by itself.
The concept on dependent types shows how to make indices that are valid by their type.

## More functions

```lean
#eval scores.back?              -- some 18
#eval scores.reverse            -- #[18, 30, 7, 12]
#eval scores.extract 1 3        -- #[7, 30]
#eval scores ++ #[1, 2]         -- #[12, 7, 30, 18, 1, 2]
#eval Array.replicate 3 0       -- #[0, 0, 0]
#eval Array.range 4             -- #[0, 1, 2, 3]
#eval scores.swapIfInBounds 0 3 -- #[18, 7, 30, 12]
#eval scores.findIdx? (· > 20)  -- some 2
```

## Building an array in a loop

```lean
def squares (n : Nat) : Array Nat := Id.run do
  let mut result := #[]
  for i in 0...n do
    result := result.push (i * i)
  return result

#eval squares 5 -- #[0, 1, 4, 9, 16]
```

Here `push` works in place, because `result` is the only user of the array.

## When does Lean copy?

An array is copied when it is changed while something else still uses the old version.

```lean
def both (xs : Array Nat) : Array Nat × Array Nat :=
  (xs, xs.push 0)

#eval both #[1] -- (#[1], #[1, 0])
```

The pair needs the old array and the new one, so `push` has to copy.
The result is always right; only the speed differs.

## Arrays of arrays

A grid is an array of rows, and each row is an array.

```lean
def grid : Array (Array Nat) := #[#[1, 2], #[3, 4]]

#eval grid[1]![0]! -- 3
```
