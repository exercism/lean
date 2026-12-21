# Design

## Goal

The goal of this exercise is to teach thunks: delaying a computation, forcing it, and using a thunk inside a type to describe data that is built on demand.

## Learning objectives

- Know that Lean computes the arguments of a function before the call, and how a thunk avoids work that is not needed.
- Know how to force a thunk with `get`, and that it is computed once at most.
- Know how to read a value whose tail is a thunk, one step at a time.
- Know how to build such a value without an end, with a recursive call that is wrapped in a thunk, and why that needs `partial`.
- Know how to turn lazy values into a new lazy value without forcing more than one step.

## Out of scope

- Defining the lazy type: `Scroll` is given, with `deriving Nonempty`.
- A generic lazy list, and general functions on it such as `iterate`, `repeat`, `map` and `filter`: these are left to a practice exercise.
- `Thunk.map`, `Thunk.bind` and `Thunk.pure`.
- Observing how often a thunk runs: the tests compare values only.

## Concepts

`thunks`:

- strict evaluation, and `Unit → α` as a delayed computation
- `Thunk`, `Thunk.mk`, `get`, and the coercion from an expression
- a thunk in a constructor, and reading such a value
- endless values with `partial` and `deriving Nonempty`

## Prerequisites

- `recursive-types`
- `termination`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The introduction works with an endless supply of tickets: it reads a prefix, counts upward and doubles every number.
The exercise asks for other functions on a type of the same shape: an element at a position, a cycle, a sum of two scrolls and a search.
`Scroll.ofList` and `Scroll.first` are given, so that the examples and the tests can build and show scrolls from task 1 on.
Task 1 asks that the thunk is not forced without need, which the tests cannot check: the technique is the concept.
In tasks 3 and 4, laziness is checked by the tests: a function that forces the whole of an endless scroll does not return.
Only `pegged` needs `partial`; Lean accepts `lineAfter`, `summed` and `cranksUntil` as structural recursion through `rest.get`.
The stub declares `pegged` as `partial def`, and the instructions say why.
A helper of `pegged` that is written after `where` is covered by that `partial`.
This is a side chapter of the story, set in the archive of `sealed-chests`, and no later chapter relies on it.
