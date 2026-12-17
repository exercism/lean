# Design

## Goal

The goal of this exercise is to teach which standard classes can be derived, and when to write an instance by hand.

## Learning objectives

- Know what `Repr`, `BEq`, `Hashable`, `Ord` and `Inhabited` provide.
- Know how to derive them for structures and enumerations.
- Know how derived `Ord` orders values.
- Know how to get `<` from `Ord` with `ltOfOrd`.
- Know how to use your own type as a `HashMap` key.
- Know that `ToString` cannot be derived, and how to write it by hand.
- Know when a hand-written instance is better than a derived one.

## Out of scope

- `LawfulBEq`, `Nonempty`, `SizeOf`, deriving handlers and `ToJson`.

## Concepts

`deriving`:

- `deriving`
- `Repr`, `BEq`, `Hashable`, `Ord`, `Inhabited`
- hand-written `ToString` instances

## Prerequisites

- `type-classes`
- `hash-maps`
- `ordering`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

`deriving ToString` is an error in Lean 4.36.
The stub declares `Scroll` without a `deriving` clause, and nothing in the stub needs one, so the stub compiles before task 1 is done.
The stub also declares the `ToString` instance, with an unfinished method, so that the test file compiles as soon as task 1 is done.
`sameScroll` is a function rather than a `BEq` instance, because `Scroll` already derives `BEq` in task 1.
