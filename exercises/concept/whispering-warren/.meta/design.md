# Design

## Goal

The goal of this exercise is to teach mutual recursion: functions that call each other, and types that contain each other.

## Learning objectives

- Know how to declare mutually recursive functions in a `mutual` block.
- Know how to declare mutually recursive inductive types.
- Know how a recursive type can contain itself inside a list (a nested type).
- Know how to write functions that follow the shape of such types.

## Out of scope

- `termination_by` and `decreasing_by` for mutual functions (see the `termination` concept).
- Mutual recursion between a function and a theorem.
- Indexed families.

## Concepts

`mutual-recursion`:

- `mutual` blocks for functions
- `mutual` blocks for inductive types
- nested inductive types
- recursion through `map` and `flatMap`

## Prerequisites

- `recursive-types`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The stub only names `Chamber` in its signatures, so it compiles before the student defines the types.
The stub declares the functions of tasks 3 to 5 on their own, and the student moves each into a `mutual` block with a helper of their choice, so the tests name no helper.
The tests never show or compare a `Chamber`, so the types need no `deriving` clause.
This is a side chapter of the story: it lies below the cave of `forking-tunnels`, and no later chapter relies on it.
