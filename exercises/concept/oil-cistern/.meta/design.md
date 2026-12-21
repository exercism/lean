# Design

## Goal

The goal of this exercise is to teach how to keep a value that changes in a mutable reference.

## Learning objectives

- Know how to create a ref with `IO.mkRef`, and how to read and write it with `get` and `set`.
- Know how to change a ref with `modify` and `modifyGet`.
- Know that a ref can be shared: stored in a structure, passed to functions, and kept by an action.
- Know when a ref is the right tool, and when `let mut` is enough.

## Out of scope

- `ST`, `ST.Ref` and `runST`.
- Refs that are shared between tasks (see the `atomics-and-locks` concept).
- `StateRefT` and `IO.stdGenRef`.

## Concepts

`mutable-references`:

- `IO.Ref`, `IO.mkRef`
- `get`, `set`, `modify`, `modifyGet`, `swap`
- refs in structures and in closures

## Prerequisites

- `io-errors`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

A `Cistern` has no `Repr` or `BEq` instance, since a ref has neither: the tests read its fields.
This is a side chapter of the story: it happens on the landing in front of the door of `vault-door`, and no later chapter relies on it.
