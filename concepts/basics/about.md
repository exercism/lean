# About

Lean is a functional programming language.
A Lean program is a list of definitions: each one gives a name to a value or to a function.
There are no statements that run one after the other, and nothing is ever reassigned.

If you know a language such as Python, JavaScript or Java, three things will look unusual at first:

- a definition is written with `def` and `:=`,
- a function has no `return`: its body is one expression, and the value of that expression is the result,
- a function is called without parentheses and commas, as in `add 2 3`.

## Defining values

A `def` has a name, a type, and a value.

```lean
def applesInBasket : Nat := 12
```

This defines `applesInBasket`, a constant of type `Nat` (a natural number: `0`, `1`, `2` and so on), with the value `12`.
Read the colon as "has type", and `:=` as "is defined as".

Lean uses `:=` for a `def`, not `=`.
`=` is for equality between expressions that already exist.

A name stands for the same value forever.
There is no way to give `applesInBasket` another value later in the file.

## Defining functions

A function is a `def` with parameters.
Each parameter has a name and a type, written `(name : Type)`.
The type after the last colon is the type of the result.

```lean
def double (n : Nat) : Nat :=
  n * 2
```

This defines `double`, a function that takes one `Nat` and returns a `Nat`.
The body is the expression `n * 2`, and its value is what the function returns.
There is no `return` keyword to write.

Parameters of the same type can share one pair of parentheses: `(a b : Nat)` is short for `(a : Nat) (b : Nat)`.

```lean
def total (a b : Nat) : Nat :=
  a + b
```

Lean can sometimes work out the type of a `def` on its own.
For example, `applesInBasket` above could have been written without `: Nat`.

This guessing, however, is fragile.
It breaks when there isn't enough information to pin down a type, as in a function whose parameters are only used with `+` or `*`.

On this track, always write out the type of every parameter, and the return type of every `def`.
This way, neither Lean nor your reader has to guess.

## Calling functions

You call a function by writing its name, followed by its arguments, separated by spaces.
Where other languages write `total(2, 3)`, Lean writes `total 2 3`.

```lean
#eval double 5  -- 10
#eval total 2 3 -- 5
```

Parentheses are only for grouping, as in arithmetic.
You need them when an argument is itself a function call or a calculation.

```lean
def quadruple (n : Nat) : Nat :=
  double (double n)

#eval quadruple 3    -- 12
#eval double (3 + 1) -- 8
#eval double 3 + 1   -- 7
```

Compare the last two lines.
A function call binds tighter than any operator, so `double 3 + 1` means `(double 3) + 1`.

~~~~exercism/caution
`double double n` does not call `double` twice.
Lean reads it as a call of `double` with two arguments, `double` and `n`, and reports an error.
Write `double (double n)`.
~~~~

A `def` can only use names that are defined earlier in the same file, so `double` has to come before `quadruple`.

## Trying out expressions with `#eval`

`#eval` evaluates an expression and shows the result.
Use it while you write your solution, to try out an expression or a function call.

```lean
#eval applesInBasket * 2 -- 24
```

In the examples of this track, the comment after an `#eval` shows the result.

Lines that start with `#eval` are a tool for exploring your code.
They are not part of your solution, and they are not graded.
The online editor does not show their output, so they are most useful when you run Lean on your own computer.

`#check` is a second tool of the same kind: it shows the type of an expression without computing it.

```lean
#check double    -- double (n : Nat) : Nat
#check double 5  -- double 5 : Nat
#check total 2 3 -- total 2 3 : Nat
```

## Comments

A line comment starts with `--` and runs to the end of the line.

```lean
-- the price of one apple, in cents
def applePrice : Nat := 50
```

A block comment starts with `/-` and ends with `-/`, and can span several lines.

```lean
/- This function triples its input.
   It is used in more than one place below. -/
def triple (n : Nat) : Nat :=
  n * 3
```

A block comment that starts with `/--` is a documentation comment.
It belongs to the definition that follows it, and an editor shows it when you hover over the name.
The exercise files of this track describe each function in such a comment.

```lean
/-- Returns the price of `count` apples, in cents. -/
def applesPrice (count : Nat) : Nat :=
  count * applePrice
```

## The namespace wrapper

Every exercise file on this track starts with a line like `namespace SomeName` and ends with `end SomeName`.
This groups your definitions under a name, so they don't clash with definitions from other files.
You don't need to do anything with it: write your own `def`s between those two lines.

## Names

By convention, the names of values and functions start with a lowercase letter and use capitals inside, as in `applesInBasket`.
The names of types, such as `Nat`, start with a capital letter.

## One more look at function calls

A function of two parameters can be given its arguments one at a time.
`total 2` is a function too: it still waits for the second number.
That is why arguments are separated by spaces and not by commas: each space applies a function to one more argument.
The concept on higher-order functions comes back to this.
