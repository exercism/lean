# About

Most recursive functions on lists follow one of a few shapes.
Do something to every element.
Keep the elements that pass a test.
Combine all the elements into one value.

Writing the same `match` again each time is tedious, and it hides the one part that differs.
The `List` namespace has a function for each shape: it walks through the list for you, and you pass it a function that says what to do with an element.

If you have used `map` and `filter` in Python or JavaScript, or streams in Java, you know the idea.
In a functional language, these functions are the everyday tool, and recursion is kept for the cases that they do not cover.

## `map` and `filter`

`map` applies a function to every element, and returns the list of the results.
`filter` keeps only the elements for which a function returns `true`.

```lean
def numbers : List Nat := [1, 2, 3, 4, 5, 6]

#eval numbers.map (fun n => n * n)         -- [1, 4, 9, 16, 25, 36]
#eval numbers.filter (fun n => n % 2 == 0) -- [2, 4, 6]
#eval numbers                              -- [1, 2, 3, 4, 5, 6]
```

Both return a new list, and `numbers` stays as it was.

`map` always returns as many elements as it was given, and it may change their type.
`filter` never changes an element, and may return fewer of them.

```lean
#eval numbers.map (fun n => s!"#{n}") -- ["#1", "#2", "#3", "#4", "#5", "#6"]
```

The short form with `·` is handy here: `(· * 2)` doubles, and `(·.name)` reads the field `name` of a structure.

`filterMap` filters and maps at once.
Its function returns an `Option`: `some` values are kept, and `none` values are dropped.

```lean
#eval numbers.filterMap (fun n => if n > 3 then some (n * 10) else none) -- [40, 50, 60]
#eval ["1", "x", "3"].filterMap String.toNat?                            -- [1, 3]
```

## `foldl`

`map` and `filter` return lists.
A **fold** combines all the elements into a single value, such as a sum.

`foldl` takes a function and a starting value.
It keeps a running result, which starts as the starting value, and it goes through the list from left to right.
At each element, it calls the function with the result so far and the element, and the answer becomes the new result.

```lean
#eval numbers.foldl (fun total n => total + n) 0 -- 21
```

Here is the same fold on a shorter list, step by step:

| element | `total` before | `total + n` |
| ------- | -------------- | ----------- |
| `1`     | `0`            | `1`         |
| `2`     | `1`            | `3`         |
| `3`     | `3`            | `6`         |

The last value, `6`, is the result of `[1, 2, 3].foldl (fun total n => total + n) 0`.

A fold is a loop with one variable.
The starting value is what the variable holds before the loop, and the function is the body of the loop.
It is also the tail recursive helper with an accumulator, written once and for all.

The result does not have to be a number, or to have the type of the elements.

```lean
#eval [1, 2, 3].foldl (fun acc n => acc * 10 + n) 0             -- 123
#eval ["a", "b", "c"].foldl (fun text word => text ++ word) ">" -- ">abc"
```

## Asking questions

`any` checks whether some element passes a test, and `all` checks whether every element does.
`find?` returns the first element that passes, if there is one.

```lean
#eval numbers.any (fun n => n > 5)   -- true
#eval numbers.all (fun n => n > 5)   -- false
#eval numbers.find? (fun n => n > 3) -- some 4
#eval numbers.find? (fun n => n > 9) -- none
```

`find?` returns an option, because there may be no such element.

## Pipelines

These functions take a list and return a list, so they chain well.
With `|>.`, each step reads like one line of a recipe.

```lean
def sumOfOddSquares (xs : List Nat) : Nat :=
  xs
    |>.filter (fun n => n % 2 == 1)
    |>.map (fun n => n * n)
    |>.foldl (fun total n => total + n) 0

#eval sumOfOddSquares numbers -- 35
```

`xs |>.filter f` means `xs.filter f`: the value on the left becomes the list that `filter` works on.

| step     | value                |
| -------- | -------------------- |
| start    | `[1, 2, 3, 4, 5, 6]` |
| `filter` | `[1, 3, 5]`          |
| `map`    | `[1, 9, 25]`         |
| `foldl`  | `35`                 |

## Which one to use

| you want…                             | function         |
| ------------------------------------- | ---------------- |
| the same number of elements, changed  | `map`            |
| some of the elements, unchanged       | `filter`         |
| some of the elements, changed         | `filterMap`      |
| one value computed from all elements  | `foldl`          |
| a yes or no about the elements        | `any`, `all`     |
| the first element that passes a test  | `find?`          |

## `foldr`

`foldr` goes from right to left, and its function takes the element first.

```lean
#eval [1, 2, 3].foldr (fun n acc => acc * 10 + n) 0 -- 321
```

For a sum, the direction makes no difference.
It matters when the function is not symmetric, as here, or when the result is a list built with `::`.

```lean
#eval [1, 2, 3].foldr (fun n acc => n :: acc) [] -- [1, 2, 3]
#eval [1, 2, 3].foldl (fun acc n => n :: acc) [] -- [3, 2, 1]
```

## `partition`

`partition` splits a list in two: the elements that pass the test, and those that do not.

```lean
#eval numbers.partition (fun n => n < 3) -- ([1, 2], [3, 4, 5, 6])
```

## Combining lists

`zip` pairs up the elements of two lists.
`zipWith` combines them with a function instead.
Both stop at the end of the shorter list.

```lean
#eval [1, 2, 3].zip ["one", "two", "three"]         -- [(1, "one"), (2, "two"), (3, "three")]
#eval [1, 2, 3].zipWith (fun a b => a + b) [10, 20] -- [11, 22]
```

## More functions of the same family

```lean
#eval numbers.takeWhile (· < 4)        -- [1, 2, 3]
#eval numbers.dropWhile (· < 4)        -- [4, 5, 6]
#eval numbers.count 3                  -- 1
#eval numbers.countP (· % 2 == 0)      -- 3
#eval [[1, 2], [3]].flatten            -- [1, 2, 3]
#eval [1, 2].flatMap (fun n => [n, n]) -- [1, 1, 2, 2]
#eval ["b", "a"].zipIdx                -- [("b", 0), ("a", 1)]
```

## They are ordinary functions

None of these functions is built into the language.
Each is a short recursive function, and you could write it yourself.

```lean
def myMap (f : Nat → Nat) (xs : List Nat) : List Nat :=
  match xs with
  | [] => []
  | x :: rest => f x :: myMap f rest

#eval myMap (· + 1) [1, 2, 3] -- [2, 3, 4]
```
