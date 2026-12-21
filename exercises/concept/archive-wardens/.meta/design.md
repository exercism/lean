# Design

## Goal

The goal of this exercise is to teach inheritance in Lean: structures and classes that extend others, and default methods.

## Learning objectives

- Know how to define a structure that extends another one, and that it inherits fields and default values.
- Know that the parent is stored in a `to…` field, and that a child is not accepted where the parent is expected.
- Know that functions of the parent's namespace work with dot notation on the child.
- Know how to write an instance of a class that extends another class.
- Know how default methods work, and how an instance overrides one.
- Know that a function that asks for the child class may use the methods of the parent class.

## Out of scope

- Structures with several parents, and fields that two parents share.
- Instance priorities and `outParam`.
- The class hierarchy of the standard library (see the `functors`, `applicatives` and `monads` concepts).

## Concepts

`inheritance`:

- `structure … extends …`
- `toParent` projections
- `class … extends …`
- default methods

## Prerequisites

- `type-classes`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The stub only names `Sweeper` and `Sentry` in signatures and instance heads, so it compiles before the student defines them.
The classes are given, because the tests define a `Guard` instance of their own (for a `Hound`) to check that `rollCall` works for any guard, and that the default `report` is used.
This is a side chapter of the story: it is set in the archive of `relic-keeper`, and no later chapter relies on it.
