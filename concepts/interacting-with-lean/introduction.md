# Introduction

A Lean file is not only a program: it is also a place to ask Lean questions.
A line that starts with `#` is a command for you.
Lean answers it while it checks the file, and the command is not a part of the compiled program.
You have used `#eval` since the first exercise.
This concept shows more commands, and a few tools for finding a mistake.

The examples use this function:

```lean
def area (width height : Nat) : Nat :=
  width * height
```

## `#eval`

`#eval` computes a value and shows it.

```lean
#eval area 3 4 -- 12
```

Lean has to know how to show the value.
A function cannot be shown, so `#eval area` is an error.
Your own types can be shown once they have `deriving Repr`.

## `#check`

`#check` shows the type of an expression, without computing anything.

```lean
#check area 3 4 -- area 3 4 : Nat
#check area 3   -- area 3 : Nat → Nat
```

With only the name of a function, `#check` shows the function as it was declared, with the names and the order of its parameters.
This also works for the functions of the standard library, so it is a quick way to look one up.

```lean
#check area          -- area (width height : Nat) : Nat
#check String.length -- String.length (b : String) : Nat
```

## `#print`

`#print` shows how a name is defined.
For a function, it shows the body.
For a structure, it shows the fields and the constructor.

```lean
#print area
-- def area : Nat → Nat → Nat :=
-- fun width height => width * height
```

## `#guard`

`#guard` computes a `Bool`.
When the result is `true`, it says nothing.
When the result is `false`, it is an error, and Lean shows it at that line.

```lean
#guard area 3 4 == 12
#guard area 0 9 == 0
```

A `#eval` shows an answer once, and you have to read it.
A `#guard` stays in the file as a small test: if a later change breaks the function, the line turns into an error.

## Tracing with `dbg_trace`

Sometimes the result of a function is wrong, and you need to see what happens on the way.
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
`dbg_trace` is a tool for looking: remove it when you have found the mistake.

## Panics

Some functions have no good answer for some arguments.
You have used the safe versions, which return an `Option`: `xs[i]?` and `head?`.
Their counterparts with a `!` return the value itself, and panic when there is none.

```lean
#eval [10, 20, 30][1]! -- 20
#eval [10, 20, 30][5]!
-- PANIC at List.get!Internal Init.GetElem:333:18: invalid index
-- 0
```

A panic does not stop the program.
It prints a message that starts with `PANIC`, and the program goes on with a default value: `0` for a number, `""` for a string, `[]` for a list.
So a panic often shows up as a wrong result somewhere else, and the message is the clue to its cause.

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
