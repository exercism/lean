# Introduction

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
