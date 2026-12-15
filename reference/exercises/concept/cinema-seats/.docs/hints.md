# Hints

## General

- The [`Array` API][array] in the Lean reference describes the functions on arrays.

## 1. Look up a seat

- `row[i]?` returns an `Option Bool`, which you can `match` on.

## 2. Book a seat

- `set!` panics when the index is too large, so check the size first.

## 3. Count the free seats

- You can use `filter` and `size`, `foldl`, or a `for` loop.

## 4. Find the best seat

- Loop over the seat numbers with `0...row.size`.
- Keep the best seat so far in a mutable `Option Nat`.
- On `Nat`, `a - b` is `0` when `b` is larger, so compute the distance with an `if`.

[array]: https://lean-lang.org/doc/reference/latest/Basic-Types/Arrays/
