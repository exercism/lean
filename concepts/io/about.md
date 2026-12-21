# About

So far, every function has been **pure**: it computes a result from its arguments, and does nothing else.
Call it twice with the same arguments, and you get the same result twice.
It cannot print, it cannot ask the user anything, and it cannot read a file.

Real programs have to do all of that.
In most languages, any function may print or read at any time, and nothing in its type says so.
Lean keeps the two worlds apart: talking to the outside world has a type of its own, `IO`.

## `IO` actions

A value of type `IO α` is an **action**: a description of something to do, which may interact with the world, and which produces a value of type `α` when it runs.

The important word is "description".
An action is a value, like a number or a string, and creating it does nothing.
It is like a recipe: writing a recipe down does not bake a cake.
Something has to run the action, and Lean does that for the action called `main`, or for an action that you give to `#eval`.

`IO.println` takes a string and returns the action that prints it as a line.
`IO.print` does the same without starting a new line.

```lean
def greet (name : String) : IO Unit := do
  IO.print "Hello, "
  IO.println name
  IO.println "Welcome!"

#eval greet "Ada"
-- Hello, Ada
-- Welcome!
```

`Unit` is a type with a single value, written `()`.
`IO Unit` is the type of an action that produces nothing interesting, like printing: it is run for what it does, and not for its result.

The `do` block is the one that you know from `Option` and `Except`.
Here it glues several actions into one: `greet "Ada"` is an action that, when it runs, runs the three prints in order.

## `main`

A program starts at an action called `main`.
Running the program means running that action.

```lean
def main : IO Unit := do
  IO.println "Hello, world!"
```

## Results from actions

An action can produce a value.
`let x ← action` runs the action and gives its result the name `x`, and `return` says what the whole block produces.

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

Loops and `let mut` work in `IO` as in any `do` block.

~~~~exercism/caution
An `IO Nat` is not a `Nat`.
`countdown 3 + 1` is an error, because `countdown 3` is an action that has not run yet, and not a number.
Inside a `do` block, `let n ← countdown 3` runs the action, and then `n` is a `Nat`.
With `let n := countdown 3`, `n` is the action itself, and nothing has run.
~~~~

## Reading input

`IO.getStdin` is an action that returns the standard input, which is usually what the user types.
Its `getLine` is an action that reads one line, including the newline at its end.

```lean
-- An action that reads the user's name and greets them; `main` can run it.
def greetByName : IO Unit := do
  let stdin ← IO.getStdin
  let line ← stdin.getLine
  let name := line.trimAscii.copy
  IO.println s!"Hello, {name}!"
```

Look at the arrows.
The first two lines run actions, so they use `←`.
The third only computes with a value that is already there, so it uses `:=`.

When there is no more input, `getLine` returns the empty string.

To read a number, read a line, trim it, then parse it with `toNat?`: `"4\n".toNat?` is `none`, but `"4\n".trimAscii.copy.toNat?` is `some 4`.

## Keep IO at the edges

The type `IO` is contagious, in one direction.
An `IO` action can call pure functions, but a pure function cannot run an `IO` action: only another action can, with `←`.
So a function that prints, however deep in the program, forces every function between it and `main` to be an action too.

That is the design working as intended.
A function without `IO` in its type is guaranteed not to print, read or change anything, and it can be tested by calling it.

So keep as much logic as possible in pure functions.
Let a few `IO` actions do the reading and printing, and call the pure functions in between.

```lean
def verdict (answer : String) : String :=
  if answer.toLower == "lean" then "Correct!" else "Wrong."

def quiz : IO Unit := do
  IO.println "Which language is this?"
  let line ← (← IO.getStdin).getLine
  IO.println (verdict line.trimAscii.copy)
```

`verdict` knows nothing about input and output, and `quiz` decides nothing.

## Actions are values

Because an action is a value, it can be stored, passed to a function, and run more than once, or never.

```lean
def twice (action : IO Unit) : IO Unit := do
  action
  action

#eval twice (IO.println "knock")
-- knock
-- knock
```

A list can hold actions, and a loop can run them.

```lean
def runAll (actions : List (IO Unit)) : IO Unit := do
  for action in actions do
    action

#eval runAll [IO.println "one", IO.println "two"]
-- one
-- two
```

Building the list printed nothing.
The printing happened when the loop ran each action.

## Other output

`IO.eprintln` prints to the standard error stream, which is where error messages belong.
`dbg_trace` and friends, which another concept covers, are for looking inside pure code while you hunt a bug.

## Standard output as a value

`IO.getStdout` returns the standard output stream, which has `putStr`, `putStrLn` and `flush`.
`IO.println` is a shorthand for writing to it.

## Command-line arguments

`main` can take the arguments of the program as a list of strings, and can return an exit code.

```lean
def mainWithArgs (args : List String) : IO UInt32 := do
  IO.println s!"{args.length} arguments"
  return 0
```

In a real program, this function would be called `main`.

## `mapM` and `forM`

`mapM`, which you know from `Except`, works for actions too: it runs an action for every element and collects the results.
`forM` does the same and throws the results away.

```lean
#eval [1, 2].forM (fun n => IO.println s!"item {n}")
-- item 1
-- item 2
```
