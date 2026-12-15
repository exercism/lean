# Introduction

So far, every function has been pure: it computes a result from its arguments, and does nothing else.
Real programs also need to talk to the world: print text, read what the user types, open files.
In Lean, these actions have their own type, `IO`.

## `IO` actions

A value of type `IO α` is an action that, when it runs, may interact with the world and then produces a value of type `α`.
`Unit` is a type with a single value, written `()`.
`IO Unit` is an action that produces nothing interesting, like printing.

`IO.println` prints a line, and `IO.print` prints without starting a new line.

```lean
def greet (name : String) : IO Unit := do
  IO.print "Hello, "
  IO.println name
  IO.println "Welcome!"

#eval greet "Ada"
-- Hello, Ada
-- Welcome!
```

A `do` block runs its actions in order, as you have seen for `Option` and `Except`.

## `main`

A program starts at an action called `main`.

```lean
def main : IO Unit := do
  IO.println "Hello, world!"
```

## Reading input

`IO.getStdin` returns the standard input, which is usually what the user types.
Its `getLine` action reads one line, including the newline at its end.

```lean
-- An action that reads the user's name and greets them; `main` can run it.
def greetByName : IO Unit := do
  let stdin ← IO.getStdin
  let line ← stdin.getLine
  let name := line.trimAscii.copy
  IO.println s!"Hello, {name}!"
```

When there is no more input, `getLine` returns the empty string.

To read a number, read a line, trim it, then parse it with `toNat?`: `"4\n".toNat?` is `none`, but `"4\n".trimAscii.copy.toNat?` is `some 4`.

## Results from actions

`let x ← action` runs an action and names its result.
An `IO` action can return a value with `return`, just like a `do` block for `Except`.

```lean
def countdown (n : Nat) : IO Nat := do
  for i in 0...n do
    IO.println s!"{n - i}..."
  IO.println "Lift off!"
  return n

#eval countdown 3
-- 3...
-- 2...
-- 1...
-- Lift off!
-- 3
```

Loops and `let mut` work in `IO` too.

## Keep IO at the edges

An `IO` action can call pure functions, but a pure function cannot run an `IO` action.
Pure functions are easier to test and to reuse, so keep as much logic as possible in them.
Let a few `IO` actions do the reading and printing, and call the pure functions in between.
