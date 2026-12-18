# Hints

## General

- [Arrays][array] in the Lean reference describes every function on arrays.
- [Arrays and Indexing][fpil] in *Functional Programming in Lean* explains what Lean asks for when you read an element.

## 1. Look into a niche

- Reading an element that may not exist gives an `Option Bool`, which has three possible values.

## 2. Fill a niche

- The introduction shows two ways to change one element, and one of them panics when the index is too large.

## 3. Count the empty niches

- An array has a `size` where a list has a `length`.

## 4. Find the best niche

- On `Nat`, a subtraction never goes below `0`, so the distance between two niches takes more than one subtraction.
- Inside a loop over the numbers of the niches, `row[i]` alone does not compile, because Lean wants a proof that `i` is in range: the introduction shows two other ways to read an element.

[array]: https://lean-lang.org/doc/reference/latest/Basic-Types/Arrays/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Arrays-and-Indexing/
