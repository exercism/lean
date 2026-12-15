# Introduction

`<` and `==` answer yes-or-no questions about two values.
To sort values, it helps to get the whole answer at once: is the first value smaller, equal or greater?

## `compare` and `Ordering`

`compare a b` returns a value of the type `Ordering`, which has three constructors:

| Constructor   | Meaning                 |
| ------------- | ----------------------- |
| `Ordering.lt` | `a` is less than `b`    |
| `Ordering.eq` | `a` is equal to `b`     |
| `Ordering.gt` | `a` is greater than `b` |

```lean
#eval compare 3 5         -- Ordering.lt
#eval compare "b" "a"     -- Ordering.gt
#eval compare 'x' 'x'     -- Ordering.eq
```

Strings are compared character by character, by character code, so uppercase letters come before lowercase ones: `compare "Zoo" "apple"` is `Ordering.lt`.

`max` and `min` return the larger and the smaller of two values.

```lean
#eval max 3 7            -- 7
#eval min "pear" "apple" -- "apple"
```

## Breaking ties

`Ordering.then` combines two comparisons.
It uses the second one only when the first is `eq`.

```lean
def compareByLengthThenText (a b : String) : Ordering :=
  (compare a.length b.length).then (compare a b)

#eval compareByLengthThenText "fig" "pear" -- Ordering.lt
#eval compareByLengthThenText "pear" "kiwi" -- Ordering.gt
```

## Sorting lists

`mergeSort` sorts a list from smallest to largest.

```lean
#eval [5, 2, 9, 1].mergeSort -- [1, 2, 5, 9]
```

To sort in another order, give `mergeSort` a function that says when `a` may come before `b`.
The function must return `true` when the two values are equal.

```lean
#eval [5, 2, 9, 1].mergeSort (fun a b => a >= b) -- [9, 5, 2, 1]
#eval ["pear", "fig", "apple"].mergeSort (fun a b => a.length <= b.length) -- ["fig", "pear", "apple"]
```

`mergeSort` is stable: values that are equal for the comparison keep their original order.

A comparison that returns an `Ordering` can be used too, by checking that it is not `gt`.

```lean
#eval ["kiwi", "fig", "pear"].mergeSort (fun a b => compareByLengthThenText a b != .gt) -- ["fig", "kiwi", "pear"]
```

## Sorting arrays

`qsort` sorts an array.
It takes a function that returns `true` when `a` must come strictly before `b`.

```lean
#eval #[5, 2, 9, 1].qsort (fun a b => a < b) -- #[1, 2, 5, 9]
#eval #[5, 2, 9, 1].qsort (fun a b => a > b) -- #[9, 5, 2, 1]
```
