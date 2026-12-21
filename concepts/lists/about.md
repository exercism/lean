# About

A **list** holds any number of values of the same type, in order.
A list literal is written between square brackets, with commas.

```lean
def primes : List Nat := [2, 3, 5, 7]
def words : List String := ["apple", "pear"]
def nothing : List Nat := []
```

`List Nat` is the type of lists of `Nat`s, and `List String` the type of lists of strings.
A list cannot mix types: `[1, "two"]` is an error.

Like every value in Lean, a list never changes.
There is no `append` that modifies a list in place: every function below returns a new list, and leaves the old one as it was.

## Building lists

`::` (pronounced "cons") puts a value in front of a list.
`++` joins two lists.

```lean
#eval 1 :: primes        -- [1, 2, 3, 5, 7]
#eval primes ++ [11, 13] -- [2, 3, 5, 7, 11, 13]
#eval primes             -- [2, 3, 5, 7]
```

Note the difference: `::` takes one value and a list, and `++` takes two lists.

In fact, every list is built from `[]` and `::`.
`[2, 3, 5]` is a short way to write `2 :: 3 :: 5 :: []`.
So a list is always one of two things: the empty list, or a first value in front of a shorter list.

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

`take n` keeps the first `n` values, and `drop n` removes them.
Neither complains when the list is shorter than `n`: they take or drop what there is.

`List.range n` builds the list of the numbers from `0` up to, but not including, `n`.

```lean
#eval List.range 4 -- [0, 1, 2, 3]
```

## Getting one value

Getting a single value may fail, because the list may be empty, or too short.
In many languages, that is an error while the program runs.
In Lean, these functions return an `Option`, so the missing case has to be handled.

```lean
#eval primes.head?    -- some 2
#eval primes.getLast? -- some 7
#eval primes[1]?      -- some 3
#eval primes[10]?     -- none
#eval nothing.head?   -- none
```

`xs[i]?` gets the value at position `i`, counting from `0`.
The `?` is a part of the notation, and a reminder that the result is an option.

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

In the pattern `x :: rest`, `x` is one value and `rest` is a list, which may be empty.
For the list `[4]`, `x` is `4` and `rest` is `[]`.

List literals work as patterns too, for lists of an exact length.

```lean
def shape (xs : List Nat) : String :=
  match xs with
  | [] => "nothing"
  | [x] => s!"a point at {x}"
  | [x, y] => s!"a line from {x} to {y}"
  | x :: rest => s!"a path from {x} with {rest.length} more points"

#eval shape [4]          -- "a point at 4"
#eval shape [4, 5]       -- "a line from 4 to 5"
#eval shape [4, 5, 6, 7] -- "a path from 4 with 3 more points"
```

As always, the patterns are tried from top to bottom, so the last one only sees lists of three values or more.

## Lists are linked lists

A `List` is a chain: each `::` holds one value and the rest of the list.
That makes some operations cheap and others costly.

| operation                       | cost                    |
| ------------------------------- | ----------------------- |
| `x :: xs`, `head?`, a pattern   | one step                |
| `xs[i]?`, `take`, `drop`        | walks `i` values        |
| `length`, `getLast?`, `reverse` | walks the whole list    |
| `xs ++ ys`                      | walks the whole of `xs` |

So values are added at the front, and a function that needs many values by position is better served by an array, which a later concept covers.

## More functions

```lean
#eval [3, 1, 2].head!          -- 3
#eval [3, 1, 2].tail           -- [1, 2]
#eval [3, 1, 2].dropLast       -- [3, 1]
#eval List.replicate 3 "ab"    -- ["ab", "ab", "ab"]
#eval [1, 2, 3].zip ["a", "b"] -- [(1, "a"), (2, "b")]
#eval [1, 2, 2, 3].eraseDups   -- [1, 2, 3]
```

`head!` stops the program with an error on an empty list.
Prefer `head?`, or a `match`.

## Nested patterns

The values of a list can be matched with patterns of their own.

```lean
def startsWithZero (xs : List Nat) : Bool :=
  match xs with
  | 0 :: _ => true
  | _ => false

#eval startsWithZero [0, 5] -- true
#eval startsWithZero [5, 0] -- false
```

A pattern can also name the first two values and the rest: `x :: y :: rest` matches every list of at least two values.

## Comparing lists

Two lists are equal when they have the same values in the same order.

```lean
#eval [1, 2] == [1, 2] -- true
#eval [1, 2] == [2, 1] -- false
```
