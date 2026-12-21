# Design

## Goal

The goal of this exercise is to teach the `Applicative` class: applying a function of several arguments to values inside a functor.

## Learning objectives

- Know how to apply a function to several wrapped values with `<$>` and `<*>`.
- Know what `pure` does.
- Know how to write an `Applicative` instance with `pure` and `seq`, and why the second argument of `seq` is a function.
- Know how an applicative differs from a monad, and why it can collect every error.
- Know how to use `List.mapA`.

## Out of scope

- `<*` and `*>`.
- `Alternative`, `<|>`, `failure` and `guard`, which are left to the `alternatives` concept.
- `LawfulApplicative` and the applicative laws.

## Concepts

`applicatives`:

- `<*>` and `pure`
- the `Applicative` class and `seq`
- applicatives that are not monads
- `List.mapA`

## Prerequisites

- `functors`
- `monads`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The introduction writes an instance for a type that gathers notes, and leaves the type that gathers errors to the exercise.
The three field checks are given, so that every task is about combining checks.
Task 1 forbids `match`, `if let` and `do`, which the tests cannot enforce: the technique is the concept.
This is a side chapter of the story: it is set at the hoist of `expedition-journal`, and no later chapter relies on it.
