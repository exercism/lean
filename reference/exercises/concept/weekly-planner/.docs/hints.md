# Hints

## General

- The [Finite Natural Numbers][fin] section of the Lean reference describes `Fin`.

## 1. Name a day

- A `Vector String 7` of names can be indexed with the day directly.

## 2. Go to the next day

- Arithmetic on `Fin 7` wraps around.

## 3. Add a task

- `plan[d]` reads the day's tasks, and `plan.set d …` replaces them.

## 4. Look up a day by number

- `if h : day < 7 then … else …` gives you a proof to index with.

[fin]: https://lean-lang.org/doc/reference/latest/Basic-Types/Finite-Natural-Numbers/
