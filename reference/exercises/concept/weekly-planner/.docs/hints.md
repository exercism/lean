# Hints

## General

- The [Finite Natural Numbers][fin] section of the Lean reference describes `Fin`.
- [Bounded Numbers][fpil] in *Functional Programming in Lean* introduces `Fin`.

## 1. Name a day

- A `Vector String 7` of names can be indexed with the day directly.

## 2. Go to the next day

- Arithmetic on `Fin 7` wraps around.

## 3. Add a task

- `plan[d]` reads the day's tasks, and `plan.set d …` replaces them.

## 4. Read a day number

- `if h : n < 7 then … else …` gives you a proof `h` that the number is in range.
- `⟨n, h⟩` builds a `Fin 7` from the number and that proof.

[fin]: https://lean-lang.org/doc/reference/latest/Basic-Types/Finite-Natural-Numbers/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Programming___-Proving___-and-Performance/Bounded-Numbers/
