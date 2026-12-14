# Design

## Goal

The goal of this exercise is to teach how to define and use enumerations in Lean.

## Learning objectives

- Know how to define an enumeration with `inductive`.
- Know how to refer to constructors, with their full name or with `.name`.
- Know how to match on an enumeration, and that Lean checks every constructor is handled.
- Know that `deriving Repr, BEq` lets values be shown and compared.

## Out of scope

- Constructors with data (see the `inductive-types` concept).
- What `deriving` does (see the `deriving` concept).
- `open` (see the `namespaces` concept).

## Concepts

`enumerations`:

- `inductive` types with constructors without data
- matching on constructors
- `deriving Repr, BEq` as a recipe

## Prerequisites

- `pattern-matching`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.
