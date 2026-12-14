# Introduction

`Option` can say that a computation failed, but not why.
`Except` can: it holds either a result or an error.

## `Except ε α`

A value of type `Except ε α` is either `.ok` with a value of type `α`, or `.error` with an error of type `ε`.

```lean
def safeDivide (a b : Nat) : Except String Nat :=
  if b == 0 then .error "division by zero" else .ok (a / b)

#eval safeDivide 10 2 -- Except.ok 5
#eval safeDivide 10 0 -- Except.error "division by zero"
```

## Matching on results

To use the result, `match` on both constructors.

```lean
def report (result : Except String Nat) : String :=
  match result with
  | .ok value => s!"the answer is {value}"
  | .error message => s!"failed: {message}"

#eval report (safeDivide 10 2) -- "the answer is 5"
#eval report (safeDivide 10 0) -- "failed: division by zero"
```

## Errors as enumerations

Strings are easy to read, but hard for a program to check.
An enumeration lists every possible error, so that code can react to each of them.

```lean
inductive PinError where
  | tooShort
  | notDigits
  deriving Repr

def checkPin (pin : String) : Except PinError String :=
  if pin.length < 4 then .error .tooShort
  else if !pin.all Char.isDigit then .error .notDigits
  else .ok pin

#eval checkPin "12"   -- Except.error (PinError.tooShort)
#eval checkPin "12ab" -- Except.error (PinError.notDigits)
#eval checkPin "1234" -- Except.ok "1234"
```

## From `Except` to `Option`

`toOption` throws away the error, and keeps only the result.

```lean
#eval (checkPin "1234").toOption -- some "1234"
#eval (checkPin "12").toOption   -- none
```

## `Option` or `Except`?

Use `Option` when there is only one obvious reason for a missing result, like looking up a key that is not in a map.
Use `Except` when there are several ways to fail, or when the caller needs to know what went wrong.
