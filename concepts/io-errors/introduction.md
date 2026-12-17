# Introduction

`IO` actions can fail: a file may be missing, or a user may type something unexpected.
When an `IO` action fails, it throws an exception, which stops the rest of the `do` block.

## Throwing

`throw (IO.userError message)` fails with an error message.

```lean
def checkAge (age : Nat) : IO Unit := do
  if age < 18 then throw (IO.userError s!"{age} is too young")
  IO.println "welcome"
```

Running an action that throws reports the error, and nothing after the `throw` happens.

## Catching

`try … catch e => …` runs an action, and handles the exception if it fails.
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

## Cleaning up

`finally` runs an action at the end, whether the `try` part succeeded or not.
It is useful for work that must always happen, such as closing a door or writing a log line.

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

With `guardedEnter 12`, the program prints `door closed`, and then the exception goes on to whoever called `guardedEnter`.

`try` can have both a `catch` and a `finally`.

## From `Except` to `IO`

Pure code reports failures with `Except`.
`IO.ofExcept` turns an `Except` into an `IO` action, which throws when the `Except` is an error.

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

## `Except` or exceptions?

Use `Except` in pure code, where the caller can see from the type that the function may fail.
Use exceptions in `IO`, where many actions may fail and the error usually stops the program or is reported to the user.
