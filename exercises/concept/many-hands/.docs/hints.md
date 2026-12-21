# Hints

## General

- The Lean reference describes the atomic operations of a ref under [Mutable References][refs], and locks under [Mutexes][sync].
- A race does not show on every run: a solution with one can pass the tests many times, and then fail.

## 1. Press the stamp

- A `get` followed by a `set` is two steps, and another task can press the stamp in between.

## 2. Claim a row

- The answer and the new value of the peg both depend on the old value, and the introduction shows an operation that gives both in one step.

## 3. Enter a find

- The check for a free line and the change of the ledger belong in the same block: between two blocks, another task can take the last line.
- A block that calls `atomically` on the mutex that it already holds waits for itself, and never ends.

## 4. Work a shift

- The result of a task of an action is an `Except`.
- A member whose find gets no tag still goes on to the next find.

[refs]: https://lean-lang.org/doc/reference/latest/IO/Mutable-References/
[sync]: https://lean-lang.org/doc/reference/latest/IO/Tasks-and-Threads/#The-Lean-Language-Reference--IO--Tasks-and-Threads--Communication-Between-Tasks--Mutexes
