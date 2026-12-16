# Introduction

A list holds any number of values of the same type, in order.
A list literal is written between square brackets, with commas.

```lean
def primes : List Nat := [2, 3, 5, 7]
def words : List String := ["apple", "pear"]
def nothing : List Nat := []
```

`List Nat` is the type of lists of `Nat`s, and `List String` the type of lists of strings.

## Building lists

`::` (pronounced "cons") puts a value in front of a list.
`++` joins two lists.

```lean
#eval 1 :: primes        -- [1, 2, 3, 5, 7]
#eval primes ++ [11, 13] -- [2, 3, 5, 7, 11, 13]
```

In fact, every list is built from `[]` and `::`.
`[2, 3, 5]` is a short way to write `2 :: 3 :: 5 :: []`.

## Common functions

```lean
#eval primes.length     -- 4
#eval primes.isEmpty    -- false
#eval primes.reverse    -- [7, 5, 3, 2]
#eval primes.contains 5 -- true
#eval primes.sum        -- 17
#eval primes.take 2     -- [2, 3]
#eval primes.drop 2     -- [5, 7]
```

Getting a single value may fail, because the list may be too short.
So these functions return an `Option`.

```lean
#eval primes.head?    -- some 2
#eval primes.getLast? -- some 7
#eval primes[1]?      -- some 3
#eval primes[10]?     -- none
#eval nothing.head?   -- none
```

`xs[i]?` gets the value at position `i`, counting from `0`.
`idxOf?` goes the other way: it returns the position of the first value equal to the one you give it.

```lean
#eval primes.idxOf? 5 -- some 2
#eval primes.idxOf? 4 -- none
```

## Pattern matching on lists

A list is either empty, `[]`, or a first value in front of the rest of the list, `x :: rest`.
These are the two patterns you need for any list.

```lean
def firstOrZero (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: _ => x

#eval firstOrZero primes -- 2
#eval firstOrZero []     -- 0
```

List literals work as patterns too, for lists of an exact length.

```lean
def shape (xs : List Nat) : String :=
  match xs with
  | [] => "nothing"
  | [x] => s!"a point at {x}"
  | [x, y] => s!"a line from {x} to {y}"
  | _ => "a path"

#eval shape [4]          -- "a point at 4"
#eval shape [4, 5]       -- "a line from 4 to 5"
#eval shape [4, 5, 6, 7] -- "a path"
```

As always, the patterns are tried from top to bottom.
