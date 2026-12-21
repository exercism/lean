# Introduction

`IO` actions can fail: a file may be missing, a connection may drop, a user may type something unexpected.
Pure code reports a failure as a value, with `Except`.
In `IO`, where almost every action can fail, Lean uses **exceptions**, which work as they do in Python, JavaScript or Java.

When an `IO` action fails, it throws an exception.
The rest of the `do` block is skipped, and so is the rest of whoever called it, until something catches the exception.
If nothing does, the program stops and reports the error.

## Throwing

`throw` fails with an error.
In `IO`, the error has the type `IO.Error`, and `IO.userError message` builds one from a message.

```lean
def checkAge (age : Nat) : IO Unit := do
  if age < 18 then throw (IO.userError s!"{age} is too young")
  IO.println "welcome"
```

When `checkAge 12` runs, nothing after the `throw` happens: `welcome` is not printed.

## Catching

`try … catch e => …` runs the actions under `try`.
If one of them throws, the rest of the `try` part is skipped, and the `catch` part runs instead.
`e` is the error, and `toString e` is its message.

```lean
def enter (age : Nat) : IO String := do
  try
    checkAge age
    return "entered"
  catch e =>
    return s!"refused: {e}"

#eval enter 20
-- welcome
-- "entered"
#eval enter 12 -- "refused: 12 is too young"
```

When nothing throws, the `catch` part is not run at all.

Both parts must produce the same type, here a `String`, because either of them may be the result.

## Cleaning up

Some work must happen whether an action succeeds or not: closing a door, releasing a lock, writing the last line of a log.
`finally` runs an action at the end of a `try`, in both cases.

```lean
def guardedEnter (age : Nat) : IO Unit := do
  try
    checkAge age
  finally
    IO.println "door closed"

#eval guardedEnter 20
-- welcome
-- door closed
```

`finally` does not catch anything.
With `guardedEnter 12`, the program prints `door closed`, and then the exception goes on to whoever called `guardedEnter`.

| part      | runs when…                   | the exception afterwards  |
| --------- | ---------------------------- | ------------------------- |
| `catch`   | the `try` part threw         | is gone: it was handled   |
| `finally` | always, after the `try` part | goes on, if there was one |

`try` can have both a `catch` and a `finally`.

## From `Except` to `IO`

A program usually has both kinds of failure: pure functions that return an `Except`, and actions that throw.
`IO.ofExcept` is the bridge.
It turns an `Except` into an `IO` action that returns the value of an `ok`, and throws for an `error`.

```lean
def parseAge (input : String) : Except String Nat :=
  match input.toNat? with
  | some age => .ok age
  | none => .error s!"{input} is not a number"

def readAge (input : String) : IO Nat := do
  let age ← IO.ofExcept (parseAge input)
  IO.println s!"age {age}"
  return age

#eval readAge "17"
-- age 17
-- 17
```

With `readAge "x"`, the second line is never reached: `IO.ofExcept` throws an exception with the message `x is not a number`.

## `Except` or exceptions?

Use `Except` in pure code, where the caller can see from the type that the function may fail.
Use exceptions in `IO`, where many actions may fail and the error usually stops the program or is reported to the user.
