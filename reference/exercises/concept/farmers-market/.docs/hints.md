# Hints

## General

- The [`List` API][list] in the Lean reference describes the functions on lists.
- `(·.name)` is short for `fun item => item.name`.

## 1. Find what each product earned

- `map` turns each item into a number.

## 2. Find what sold out

- First `filter` the items, then `map` them to their names.

## 3. Count the day's revenue

- `foldl` with a starting value of `0` can add up the earnings.
- You can also reuse `earnings` and add up its result.

## 4. Find a product nobody bought

- `find?` returns the whole item, and you need only its name.
- `Option.map` can apply a function inside an `Option`.

## 5. Write the restock list

- This is a pipeline: `filter`, then `map`.
- String interpolation can build each line.

[list]: https://lean-lang.org/doc/reference/latest/Basic-Types/Linked-Lists/
