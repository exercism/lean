# Design

## Goal

The goal of this exercise is to teach how tasks share a value that changes without losing an update.

## Learning objectives

- Know what a race is, and why a `get` followed by a `set` is one.
- Know that `modify`, `modifyGet` and `swap` are atomic, and how `modifyGet` makes a decision and a change in one step.
- Know how to protect a larger value with `Std.Mutex`, and how to read and change it inside `atomically`.
- Know that a check and the change that depends on it belong in one block.
- Know what a deadlock is.

## Out of scope

- Waiting for a change with `Std.Condvar` and `atomicallyOnce`.
- `Std.Channel`, `Std.SharedMutex`, `Std.RecursiveMutex` and `tryAtomically`.

## Concepts

`atomics-and-locks`:

- races between tasks that share a ref
- atomic operations: `modify`, `modifyGet`, `swap`
- `Std.Mutex`, `Std.Mutex.new`, `atomically`
- deadlocks

## Prerequisites

- `concurrency`
- `mutable-references`
- `state`: the block of `atomically` reads and writes the value with `get`, `set` and `modify`.

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

No test can prove that a solution has no race.
Each task has a test in which eight tasks start at the same moment and repeat the operation many times, so a `get` followed by a `set` fails it on most runs on a machine with several cores, but not on all.
A correct solution passes on every run.
This is a side chapter of the story: it follows `relic-tags` in the inner vault, and no later chapter relies on it.
