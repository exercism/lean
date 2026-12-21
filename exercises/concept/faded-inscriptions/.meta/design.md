# Design

## Goal

The goal of this exercise is to teach the `Functor` class: mapping a function over the values inside a type.

## Learning objectives

- Know what `<$>` and `<&>` do for lists and options.
- Know that `Functor` is a class of type constructors (`f : Type → Type`).
- Know how to write a `Functor` instance for a structure and for an inductive type.
- Know the two rules that a `map` should follow.
- Know how to write a function for any functor, and how to map through two functors.

## Out of scope

- `Functor.mapConst` and `<$`.
- `LawfulFunctor` and proofs of the rules.
- `Applicative` and `Monad` (see the `applicatives` and `monads` concepts).

## Concepts

`functors`:

- `Functor`, `map`, `<$>`, `<&>`
- instances for your own types
- functions with a `[Functor f]` constraint

## Prerequisites

- `type-classes`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

Both types are given, because the stub's instances and signatures mention them in an applied form.
This is a side chapter of the story: it is set in the archive of `sealed-chests` and `relic-keeper`, and no later chapter relies on it.
