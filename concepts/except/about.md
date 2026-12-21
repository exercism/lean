# About

`Option` can say that a computation failed, but not why.
"No result" is enough when there is one obvious reason, such as a key that is not in a map.
It is not enough for a form that can be wrong in five ways.

Most languages handle this with exceptions: a function **throws**, the normal flow stops, and some caller further up may **catch**.
Nothing in the type of a function says whether it throws, so it is easy to forget that it can.

Lean takes the road that it took with `Option`: a failure is an ordinary value, and the type says that it can happen.
`Except` holds either a result or an error.

## `Except ε α`

A value of type `Except ε α` is either `.ok` with a value of type `α`, or `.error` with an error of type `ε`.
The error type comes first: `Except String Nat` is a `Nat` on success, and a `String` that explains the failure otherwise.

```lean
def safeDivide (a b : Nat) : Except String Nat :=
  if b == 0 then .error "division by zero" else .ok (a / b)

#eval safeDivide 10 2 -- Except.ok 5
#eval safeDivide 10 0 -- Except.error "division by zero"
```

Nothing is thrown here.
`safeDivide 10 0` returns a value, like any call, and that value happens to be an error.

## Matching on results

As with `Option`, the result is inside a wrapper, and the caller has to open it.
To use the result, `match` on both constructors.

```lean
def report (result : Except String Nat) : String :=
  match result with
  | .ok value => s!"the answer is {value}"
  | .error message => s!"failed: {message}"

#eval report (safeDivide 10 2) -- "the answer is 5"
#eval report (safeDivide 10 0) -- "failed: division by zero"
```

A caller cannot use the number without saying what happens to the error, because there is no number to use until the `match` has found one.

A function that calls another one and cannot deal with its error passes the error on.

```lean
def average (total count : Nat) : Except String Nat :=
  match safeDivide total count with
  | .error message => .error message
  | .ok mean => .ok mean

#eval average 12 0 -- Except.error "division by zero"
```

## Errors as enumerations

Strings are easy to read, but hard for a program to check: code that reacts to an error would have to compare texts.
An enumeration lists every possible error, so that a `match` can react to each of them, and Lean can check that none is forgotten.

```lean
inductive PinError where
  | tooShort
  | tooLong
  deriving Repr

def checkPin (pin : String) : Except PinError String :=
  if pin.length < 4 then .error .tooShort
  else if pin.length > 8 then .error .tooLong
  else .ok pin

#eval checkPin "12"        -- Except.error (PinError.tooShort)
#eval checkPin "123456789" -- Except.error (PinError.tooLong)
#eval checkPin "1234"      -- Except.ok "1234"
```

A pattern can look at the wrapper and at the error in one go.

```lean
def pinAdvice (pin : String) : String :=
  match checkPin pin with
  | .ok _ => "fine"
  | .error .tooShort => "use at least 4 digits"
  | .error .tooLong => "use at most 8 digits"

#eval pinAdvice "12" -- "use at least 4 digits"
```

## From `Except` to `Option`

`toOption` throws away the error, and keeps only the result.

```lean
#eval (checkPin "1234").toOption -- some "1234"
#eval (checkPin "12").toOption   -- none
```

## `Option` or `Except`?

| use `Option` when…                                   | use `Except` when…                         |
| ---------------------------------------------------- | ------------------------------------------ |
| there is one obvious reason for a missing result     | there are several ways to fail             |
| the caller only needs to know that nothing was found | the caller needs to know what went wrong   |

## More functions

```lean
#eval (safeDivide 10 2).toBool                       -- true
#eval (safeDivide 10 2).map (· + 1)                  -- Except.ok 6
#eval (safeDivide 10 0).mapError (fun e => e.length) -- Except.error 16
#eval (safeDivide 10 2).bind (safeDivide 100)        -- Except.ok 20
```

`map` changes the result and leaves an error alone, `mapError` does the opposite, and `bind` chains a second step that may fail, as for `Option`.

## Errors that carry data

An error type can be any inductive type, so an error can carry the details that a message needs.

```lean
inductive AgeError where
  | notANumber (text : String)
  | tooYoung (age minimum : Nat)
  deriving Repr

def checkAge (text : String) : Except AgeError Nat :=
  match text.toNat? with
  | none => .error (.notANumber text)
  | some age => if age < 18 then .error (.tooYoung age 18) else .ok age

#eval checkAge "x"  -- Except.error (AgeError.notANumber "x")
#eval checkAge "12" -- Except.error (AgeError.tooYoung 12 18)
```

## The nested `match` problem

Passing errors on by hand, as `average` does, gets long when a function has three or four steps that may fail.
The concept on `do` notation shows how Lean writes such chains without the nesting.

## Why the error type comes first

`Except ε` with its first parameter filled in is a type that still takes one parameter, like `Option` and `List`.
That shape is what lets `Except String` work with `do`, `map` and the other tools that later concepts cover.
