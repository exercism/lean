# Introduction

You rarely need to walk through a list yourself.
The `List` namespace has functions that walk through a list for you.
You give them a function that says what to do with each element.

## `map` and `filter`

`map` applies a function to every element, and returns the list of results.
`filter` keeps only the elements for which a function returns `true`.

```lean
def numbers : List Nat := [1, 2, 3, 4, 5, 6]

#eval numbers.map (fun n => n * n)         -- [1, 4, 9, 16, 25, 36]
#eval numbers.filter (fun n => n % 2 == 0) -- [2, 4, 6]
```

`filterMap` does both at once.
Its function returns an `Option`: `some` elements are kept, and `none` elements are dropped.

```lean
#eval numbers.filterMap (fun n => if n > 3 then some (n * 10) else none) -- [40, 50, 60]
```

## `foldl` and `foldr`

A fold combines all elements into a single value.
`foldl` takes a function, a starting value, and goes from left to right.
The function receives the value so far and the next element.

```lean
#eval numbers.foldl (fun total n => total + n) 0 -- 21
#eval [1, 2, 3].foldl (fun acc n => acc * 10 + n) 0 -- 123
```

`foldr` goes from right to left, and its function takes the element first.

```lean
#eval [1, 2, 3].foldr (fun n acc => acc * 10 + n) 0 -- 321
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

`partition` splits a list in two: the elements that pass the test, and those that do not.

```lean
#eval numbers.partition (fun n => n < 3) -- ([1, 2], [3, 4, 5, 6])
```

## Combining lists

`zip` pairs up the elements of two lists.
`zipWith` combines them with a function instead.
Both stop at the end of the shorter list.

```lean
#eval [1, 2, 3].zip ["one", "two", "three"] -- [(1, "one"), (2, "two"), (3, "three")]
#eval [1, 2, 3].zipWith (fun a b => a + b) [10, 20] -- [11, 22]
```

## Pipelines

These functions return lists, so they chain well with `|>`.
Each step reads like one line of a recipe.

```lean
def sumOfOddSquares (xs : List Nat) : Nat :=
  xs
    |>.filter (fun n => n % 2 == 1)
    |>.map (fun n => n * n)
    |>.foldl (fun total n => total + n) 0

#eval sumOfOddSquares numbers -- 35
```

`|>.map f` is short for `|> fun xs => xs.map f`: the value on the left becomes the list that `map` works on.
