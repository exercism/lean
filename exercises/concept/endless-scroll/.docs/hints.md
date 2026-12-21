# Hints

## General

- [Lazy Computations][thunks] in the Lean reference describes `Thunk`, `Thunk.get` and the coercion that wraps an expression.
- A scroll is read like any other inductive type, with `match`: the only new step is to force `rest` when the next line is wanted.

## 1. Read what shows

- A thunk does its work when its value is asked for, so what matters is the branch in which that happens.

## 2. Turn the crank

- Two things get smaller with every turn, the number of turns and the scroll, and either of them can end the search.

## 3. Set the pegs

- This function never reaches an end, so Lean cannot be shown that it finishes: the `termination` concept has a keyword for that case, and it goes in front of `def` in the exercise file.
- When the wheel has gone round, the function needs the whole list of pegs again, and by then it has taken the list apart: a helper that still sees the parameter, for example after `where`, can start over.

## 4. Couple two drums

- The rest of the new scroll has to be a thunk as well: a recursive call that is written where a `Thunk Scroll` is expected is wrapped, and one that is bound with `let` first runs at once.

## 5. Wait for a large number

- The count for the rest of the scroll is an `Option`, and one more turn has to be added inside it.

[thunks]: https://lean-lang.org/doc/reference/4.36.0/Basic-Types/Lazy-Computations/
