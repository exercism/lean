# Hints

## General

- [Tasks and Threads][tasks] in the Lean reference describes tasks, promises and the actions that work with them.
- A task starts to run when it is created, and not when someone asks for its result.

## 1. Search a gallery

- `Task.spawn` takes a function from `Unit`, and not the value itself.

## 2. Search every gallery

- A single `map` that starts a task and waits for it searches one gallery at a time.

## 3. Write the report

- `get` waits, so a function that calls it cannot return before the searcher does.

## 4. Hear everyone out

- Some searchers in the tests wait for a whistle that a later searcher blows, so a searcher that runs only when the one before it has finished waits in vain.
- The result of a task of an action is an `Except`, and the `.error` case holds the error that was thrown.

## 5. Call the roll

- The check is an action, so it cannot be the condition of `List.filter`.

[tasks]: https://lean-lang.org/doc/reference/latest/IO/Tasks-and-Threads/
