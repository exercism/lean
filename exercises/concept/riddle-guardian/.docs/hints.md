# Hints

## General

- [IO][io] in the Lean reference describes the actions for the console and for files.
- [Hello, World!][fpil] in *Functional Programming in Lean* explains how `IO` actions are run.

## 2. Hear an answer

- A line that was read still has its line break at the end.
- At the end of the input, reading a line gives an empty string, and not an error.

## 3. Check an answer

- `readAnswer` has already cleaned the answer, but nobody has cleaned the expected answer.

## 4. Run the trial

- `←` runs an action and gives you its result, while `:=` only gives the action a name without running it.
- An action that is called for what it prints can stand on a line of its own.

[io]: https://lean-lang.org/doc/reference/latest/IO/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Hello___-World___/
