# About

`<` and `==` answer yes-or-no questions about two values.
To sort values, it helps to get the whole answer at once: is the first value smaller, equal or greater?

## `compare` and `Ordering`

`compare a b` returns a value of the type `Ordering`, an enumeration with three constructors:

| constructor   | meaning                 |
| ------------- | ----------------------- |
| `Ordering.lt` | `a` is less than `b`    |
| `Ordering.eq` | `a` is equal to `b`     |
| `Ordering.gt` | `a` is greater than `b` |

```lean
#eval compare 3 5     -- Ordering.lt
#eval compare "b" "a" -- Ordering.gt
#eval compare 'x' 'x' -- Ordering.eq
```

Other languages return a negative number, zero or a positive number for this.
Lean uses a type that can say nothing else.

Strings are compared character by character, by code point, so uppercase letters come before lowercase ones: `compare "Zoo" "apple"` is `Ordering.lt`.

An `Ordering` is a value like any other, so you can match on it, or compare it with `==`.

```lean
def verdict (mine yours : Nat) : String :=
  match compare mine yours with
  | .lt => "you win"
  | .eq => "a tie"
  | .gt => "I win"

#eval verdict 3 5 -- "you win"
```

`max` and `min` return the larger and the smaller of two values.

```lean
#eval max 3 7            -- 7
#eval min "pear" "apple" -- "apple"
```

## Breaking ties

Often one comparison is not enough: sort by score, and by name when the scores are equal.
`Ordering.then` combines two comparisons.
It uses the second one only when the first is `eq`.

```lean
def compareByLengthThenText (a b : String) : Ordering :=
  (compare a.length b.length).then (compare a b)

#eval compareByLengthThenText "fig" "pear"  -- Ordering.lt
#eval compareByLengthThenText "pear" "kiwi" -- Ordering.gt
```

In the first line, the lengths differ, so they decide.
In the second, both strings have four characters, so the texts are compared.

## Sorting lists

`mergeSort` sorts a list from smallest to largest.
It returns a new list.

```lean
#eval [5, 2, 9, 1].mergeSort -- [1, 2, 5, 9]
```

To sort in another order, give `mergeSort` a function of two values that says whether the first may come before the second.

```lean
#eval [5, 2, 9, 1].mergeSort (fun a b => a >= b)                           -- [9, 5, 2, 1]
#eval ["pear", "fig", "apple"].mergeSort (fun a b => a.length <= b.length) -- ["fig", "pear", "apple"]
```

~~~~exercism/caution
The function must return `true` when the two values are equal: write `<=` or `>=`, and not `<` or `>`.
~~~~

`mergeSort` is **stable**: values that are equal for the comparison keep their original order.

A comparison that returns an `Ordering` can be used too.
"`a` may come before `b`" means that the comparison is not `gt`.

```lean
#eval ["kiwi", "fig", "pear"].mergeSort (fun a b => compareByLengthThenText a b != .gt) -- ["fig", "kiwi", "pear"]
```

## Sorting arrays

`qsort` sorts an array.
Unlike `mergeSort`, it takes a function that returns `true` when `a` must come strictly before `b`, so here the function is written with `<` or `>`.

```lean
#eval #[5, 2, 9, 1].qsort (fun a b => a < b) -- #[1, 2, 5, 9]
#eval #[5, 2, 9, 1].qsort (fun a b => a > b) -- #[9, 5, 2, 1]
```

`qsort` is not stable: equal values may change places.

## More about `Ordering`

`swap` turns an ordering around, which sorts in the opposite direction.
`isLE` and `isGE` turn an ordering into a `Bool`.

```lean
#eval (compare 3 5).swap -- Ordering.gt
#eval (compare 3 5).isLE -- true
#eval (compare 5 5).isGE -- true
```

`compare` also works for lists of comparable values: it looks at the first values that differ.

```lean
#eval compare [1, 2] [1, 3] -- Ordering.lt
#eval compare [1, 2] [1]    -- Ordering.gt
```

## Largest and smallest of a list

```lean
#eval [5, 2, 9, 1].max?    -- some 9
#eval [5, 2, 9, 1].min?    -- some 1
#eval ([] : List Nat).max? -- none
```

## Where `compare` comes from

`compare` works for every type that has an instance of the class `Ord`.
The concepts on type classes and on deriving show how to give your own types one.
