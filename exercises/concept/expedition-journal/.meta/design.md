# Design

## Goal

The goal of this exercise is to teach what a monad is, by building one.

## Learning objectives

- Know that `Option`, `Except`, `IO`, `List` and `Id` share `pure` and `bind`.
- Know how to use `bind`, and how a `do` block is a chain of `bind`s.
- Know that `Monad` is a type class, and that a `Monad` instance makes `do` work.
- Know how to write a `Monad` instance.

## Out of scope

- `StateM` (see the `state` concept).
- Stacking monads (see the `monad-transformers` concept).
- Practice with `>>=`, `Functor` and `<$>`: the concept shows them, but no task needs them.
- The monad laws, `Applicative` and `Seq` in detail, `LawfulMonad`.

## Concepts

`monads`:

- `pure` and `bind`
- `Monad`

## Prerequisites

- `type-classes`
- `io-errors` (for the story: the hoist hangs behind the door of `vault-door`)

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The `Logged` type is the writer monad, under a friendlier name.
