# About

Programs rarely work at the first try.
Finding out why is a skill of its own, and most of it is asking good questions: what does this piece return, what type does that name have, and does this function ever get called at all?

In many languages, you answer such questions by running the program and printing things.
In Lean, you can ask the file itself.
A line that starts with `#` is a **command**: a question for Lean, which it answers while it checks the file.
A command is not a part of the compiled program, so you can add and remove commands freely.

You have used one command since the first exercise, `#eval`.
This concept shows two more of them, and two tools for the times when something goes wrong at run time.

The examples use this function:

```lean
def area (width height : Nat) : Nat :=
  width * height
```

## `#eval`: what is the value?

`#eval` computes a value and shows it.

```lean
#eval area 3 4 -- 12
```

When a function gives a wrong answer, the first thing to try is a smaller question.
Evaluate the function on the simplest arguments that you can think of, where you know the answer without a calculation: an empty list, a zero, a list with one element.
A mistake is much easier to see in `area 1 1` than in the middle of a long computation.

Lean has to know how to show the value.
A function cannot be shown, so `#eval area` is an error.
Your own types can be shown once they have `deriving Repr`.

## `#check`: what is the type?

`#check` shows the type of an expression, without computing anything.

```lean
#check area 3 4 -- area 3 4 : Nat
#check area 3   -- area 3 : Nat → Nat
```

The second line explains a kind of error that is easy to make: with one argument missing, the result is not a number, but a function that still waits for the height.

With only the name of a function, `#check` shows the function as it was declared, with the names and the order of its parameters.

```lean
#check area          -- area (width height : Nat) : Nat
#check String.length -- String.length (b : String) : Nat
```

This is worth a habit.
Two parameters of the same type can be swapped by accident, and Lean will not complain, because the types still fit.
`#check` shows which one comes first.
It works for the functions of the standard library too, so it is a quick way to look one up.

## `#guard`: is this still true?

`#guard` computes a `Bool`.
When the result is `true`, it says nothing.
When the result is `false`, it is an error, and Lean shows it at that line.

```lean
#guard area 3 4 == 12
#guard area 0 9 == 0
```

A `#eval` shows an answer once, and you have to read it and judge it.
A `#guard` stays in the file as a small test.
If a later change breaks the function, the line turns into an error, and you hear about it at once.

A good routine is to turn every `#eval` that taught you something into a `#guard`.

## `dbg_trace`: what happens on the way?

Sometimes the result is wrong, and the small questions do not show why.
Then you need to watch the function work.

`dbg_trace` prints a message each time the code below it runs.
Its message can contain values in braces, as in `s!"…"`.

```lean
def countdown (n : Nat) : List Nat :=
  dbg_trace "countdown {n}"
  match n with
  | 0 => [0]
  | k + 1 => (k + 1) :: countdown k

#eval countdown 2
-- countdown 2
-- countdown 1
-- countdown 0
-- [2, 1, 0]
```

The trace shows every call with its argument, in the order in which the calls happen.
For a recursive function, this is often all it takes.
You know which arguments the calls should have, so the first line that surprises you is where the mistake is.

`dbg_trace` is a tool for looking, and not a part of the solution: remove it when you have found the mistake.

## Panics: what went wrong?

Some functions have no good answer for some arguments: the element at index `5` of a list with three elements, for example.
You have used the safe versions, which return an `Option`: `xs[i]?` and `head?`.
Their counterparts with a `!` return the value itself, and **panic** when there is none.

```lean
#eval [10, 20, 30][1]! -- 20
#eval [10, 20, 30][5]!
-- PANIC at List.get!Internal Init.GetElem:333:18: invalid index
-- 0
```

In many languages, such a mistake stops the program.
In Lean, a panic does not.
It prints a message that starts with `PANIC`, and the program goes on with a default value: `0` for a number, `""` for a string, `[]` for a list.

~~~~exercism/caution
Because the program goes on, a panic often shows up as a wrong result somewhere else.
A sum that is too small may come from an index that was out of range, far away from the sum.
When a result makes no sense, look for a line that starts with `PANIC` in the output: its message says what happened.
~~~~

Your own functions can panic with `panic!` and a message.

```lean
def half (n : Nat) : Nat :=
  if n % 2 == 1 then panic! s!"{n} is odd" else n / 2

#eval half 7
-- PANIC at half …: 7 is odd
-- 0
```

Prefer a function that cannot panic, such as one that returns an `Option`.
Keep `panic!` for cases that should never happen.

## Which tool for which question

| Question                                                       | Tool                |
| -------------------------------------------------------------- | ------------------- |
| What does this expression give?                                | `#eval`             |
| What type does it have, and in which order are the parameters? | `#check`            |
| Does this still hold after my change?                          | `#guard`            |
| Which calls happen, and with which arguments?                  | `dbg_trace`         |
| Why is there a default value where a real one should be?       | the `PANIC` message |

## `#print`: how is it defined?

`#print` shows the definition behind a name.
For a function, it shows the body.
For a structure, it shows the fields and the constructor.

```lean
#print area
-- def area : Nat → Nat → Nat :=
-- fun width height => width * height
```

Use it when you want to know what a function really does, and not what its name promises.

```lean
structure Point where
  x : Nat
  y : Nat

#print Point
-- structure Point : Type
-- number of parameters: 0
-- fields:
--   Point.x : Nat
--   Point.y : Nat
-- constructor:
--   Point.mk (x y : Nat) : Point
```

## `_`: what goes here?

An underscore in the place of an expression is a **hole**.
Lean cannot fill it, and its error message says what it would need: the type that is expected there, after `⊢`, and the names that are in scope, with their types.

```lean
def describe (n : Nat) : String := _
-- error: don't know how to synthesize placeholder
-- context:
-- n : Nat
-- ⊢ String
```

This is a way to write a long expression from the outside in: put a hole where you are unsure, read what is expected, and fill it.

## `#synth`: is there an instance?

`#synth` asks whether a type has an instance of a type class, and names the instance that it finds.
It answers the question behind every `failed to synthesize` error.

```lean
#synth Repr Nat              -- instReprNat
#synth ToString (List Nat)   -- instToStringList
#synth Repr (Nat → Nat)      -- error: failed to synthesize
```

## `#check` with `@`

`#check` hides the arguments that Lean fills in by itself.
With `@` before the name, it shows the whole type, with the implicit arguments in braces.

```lean
#check @List.map -- @List.map : {α : Type u_1} → {β : Type u_2} → (α → β) → List α → List β
```

## `example`: check without a name

`example` is a definition without a name.
Lean checks it and then forgets it, so it cannot clash with anything.
With `rfl`, it states a fact that Lean verifies by computing both sides, like a `#guard` that is written as an equation.

```lean
example : area 3 4 = 12 := rfl
```

## Reading an error message

An error message looks long, but it has a fixed shape, and three parts answer most questions.

```lean
#check area "a" 2
-- error: Application type mismatch: The argument
--   "a"
-- has type
--   String
-- but is expected to have type
--   Nat
-- in the application
--   area "a"
```

1. The position, before the message: the line and the column where Lean gave up, which is at or after the mistake.
2. What Lean found: here, the argument `"a"`, of type `String`.
3. What Lean expected: here, a `Nat`.

Read the two types first.
Most errors in the exercises are a value of one type in the place of another, and the two types say which.

## Every tool at a glance

| Question                                                       | Tool                |
| -------------------------------------------------------------- | ------------------- |
| What does this expression give?                                | `#eval`             |
| What type does it have, and in which order are the parameters? | `#check`            |
| Which arguments does Lean fill in by itself?                   | `#check @name`      |
| What does this function really do?                             | `#print`            |
| What is expected at this place?                                | `_`                 |
| Does this type have an instance?                               | `#synth`            |
| Does this still hold after my change?                          | `#guard`, `example` |
| Which calls happen, and with which arguments?                  | `dbg_trace`         |
| Why is there a default value where a real one should be?       | the `PANIC` message |
