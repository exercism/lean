# Design

## Goal

The goal of this exercise is to teach how to declare classes, write instances, and use them in generic functions.

## Learning objectives

- Know what a type class is, and how it differs from a generic function.
- Know how to declare a class with methods.
- Know how to write an instance for a type.
- Know how to call methods, and how Lean picks the instance.
- Know how to write functions with instance constraints such as `[Device α]`.
- Know that `toString`, `==`, `<` and `compare` are methods of standard classes.

## Out of scope

- Deriving standard classes (see the `deriving` concept).
- Arithmetic classes (see the `operator-overloading` concept).
- `Monad` (see the `monads` concept).
- Default methods, instance priorities, `outParam` and class inheritance with `extends`.

## Concepts

`type-classes`:

- `class`
- `instance`
- instance constraints

## Prerequisites

- `generics`
- `list-functions`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The `Device` class is given in the stub, because the functions in the stub need it to compile.
