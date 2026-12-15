# Design

## Goal

The goal of this exercise is to teach how to read and write generic functions and types.

## Learning objectives

- Know how to read types that contain type variables, such as `List α → Option α`.
- Know how to write explicit and implicit type parameters.
- Know that Lean adds unbound type variables as implicit parameters.
- Know how to define generic structures and inductive types.
- Know how to write functions that change the type parameter, such as `Locker α → Locker β`.

## Out of scope

- Constraints such as "values of `α` can be compared" (see the `type-classes` concept).
- Universe levels, `Sort`, and explicit application with `@`.

## Concepts

`generics`:

- type parameters
- implicit parameters
- generic structures and inductive types

## Prerequisites

- `lists`
- `structures`
- `namespaces`
- `list-functions`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The `#check @List.head?` example shows a universe variable, `Type u_1`.
The introduction does not explain it: students can read it as `Type`.
