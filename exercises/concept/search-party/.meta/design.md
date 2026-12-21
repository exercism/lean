# Design

## Goal

The goal of this exercise is to teach how to run computations and actions at the same time with tasks.

## Learning objectives

- Know how to start a pure computation with `Task.spawn`, and how to wait for it with `get`.
- Know the pattern for many tasks: start all of them, then wait for each.
- Know how to continue with the result of a task without waiting, with `Task.map`.
- Know how to run `IO` actions as tasks with `IO.asTask`, and how an error of such a task is handled.
- Know how to ask whether a task has finished, and what a promise is.

## Out of scope

- State that tasks share, and how to protect it (see the `atomics-and-locks` concept).
- Cancelling a task (`IO.cancel`, `IO.checkCanceled`), `IO.waitAny`, task priorities and dedicated threads.
- `Task.bind`, `IO.bindTask`, `IO.mapTask`.

## Concepts

`concurrency`:

- `Task`, `Task.spawn`, `Task.get`, `Task.pure`
- `Task.map`, `Task.mapList`
- `IO.asTask`, `IO.wait`, `IO.ofExcept`, `BaseIO`
- `IO.hasFinished`, `IO.sleep`
- `IO.Promise`

## Prerequisites

- `io-errors`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

Tests cannot see whether pure tasks ran at the same time, so tasks 1 and 2 only check the results.
Task 3 is tested with a promise that is resolved after `report` returns, and task 4 with searchers that wait for a promise that a later searcher resolves.
A solution that waits too early would never finish such a test, so the helper `withWhistle` of the test file resolves the promise itself after one second, with a value that makes the test fail.
A correct solution never waits for that second, so its results do not depend on timing.
This is a side chapter of the story: it happens on the landing in front of the door of `vault-door`, and no later chapter relies on it.
