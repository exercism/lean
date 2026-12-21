# About

A function receives values and returns a value, when the program runs.
A **macro** receives code and returns code, while Lean reads your file.
It is a small program that turns new syntax into ordinary Lean syntax, before anything is compiled or evaluated.

`notation` already does a simple form of this: it maps one pattern to one expression.
A macro can do more: it can have several cases, repeat itself, and compute what it produces.

## A first macro

`macro` declares new syntax, and what it expands to.

```lean
macro "sq!" x:term:max : term => `($x * $x)

#eval sq! 7       -- 49
#eval sq! (2 + 3) -- 25
```

Piece by piece:

| piece        | meaning                                                                           |
| ------------ | --------------------------------------------------------------------------------- |
| `"sq!"`      | the new keyword                                                                   |
| `x:term:max` | an argument follows, called `x`: a term at precedence `max`                       |
| `: term`     | the whole thing is a term, so it can be used anywhere an expression can           |
| `` `(…) ``   | a **quotation**: the Lean code that `sq! …` is replaced with                      |
| `$x`         | an **antiquotation**: the place in the quotation where the argument's code is put |

A term at precedence `max` is a number, a name or an expression in parentheses: something that needs no parentheses around it.

The macro never sees the number `5`.
It sees the code `(2 + 3)`, and pastes it twice.

| you write     | Lean compiles       |
| ------------- | ------------------- |
| `sq! 7`       | `7 * 7`             |
| `sq! (2 + 3)` | `(2 + 3) * (2 + 3)` |

~~~~exercism/note
Many macros have a name that ends with `!`, as `sq!` does.
Lean does not require it, but it warns the reader that this is not a function call.
~~~~

## Several arguments

Arguments can be separated by keywords of your choice.

The example below uses `max a b`, which returns the larger of two values, and `min a b`, which returns the smaller.

```lean
macro "clamp " x:term " within " lo:term " upto " hi:term : term =>
  `(min (max $x $lo) $hi)

#eval clamp 15 within 0 upto 10 -- 10
```

~~~~exercism/caution
Each keyword of a macro becomes a reserved word from then on, also in every file that imports this one.
If you picked `and`, the function `and` could no longer be called by its name.
Pick words that are not already names in Lean.
~~~~

## `syntax` and `macro_rules`

`macro` does two things at once.
They can be done separately: `syntax` declares the shape of new syntax, and `macro_rules` gives its expansion, case by case, like a `match` on code.

`term,*` means any number of terms, separated by commas.
In a pattern, `$xs,*` matches all the terms that are left.

```lean
syntax "sum[" term,* "]" : term

macro_rules
  | `(sum[]) => `(0)
  | `(sum[$x]) => `($x)
  | `(sum[$x, $xs,*]) => `($x + sum[$xs,*])

#eval sum[1, 2, 3] -- 6
#eval sum[]        -- 0
```

The last rule produces code that uses `sum[…]` again, with one term less.
Lean keeps expanding until no macro is left, so this is recursion, written with rules about code.

| step | code               | rule that applies next |
| ---- | ------------------ | ---------------------- |
| 0    | `sum[1, 2, 3]`     | third                  |
| 1    | `1 + sum[2, 3]`    | third                  |
| 2    | `1 + (2 + sum[3])` | second                 |
| 3    | `1 + (2 + 3)`      | none: ordinary Lean    |

## Macros that compute

A macro can look at its arguments and compute with them, when they are literals.
The body of a rule can be a `do` block, as in loops, but without `Id.run`: Lean runs it when it expands the macro.

| piece                   | meaning                                            |
| ----------------------- | -------------------------------------------------- |
| `num`                   | in `syntax`: the argument must be a number literal |
| `n.getNat`              | the value of the literal `n`, as a `Nat`           |
| `Lean.quote v`          | the code that writes the value `v`                 |
| `$(e)`                  | in a quotation: insert the code computed by `e`    |
| `Lean.Macro.throwError` | stop with an error message, at compile time        |

```lean
syntax "countdown!" num : term

macro_rules
  | `(countdown! $n) => do
    let k := n.getNat
    if k > 10 then Lean.Macro.throwError "countdowns start at 10 or less"
    `($(Lean.quote (List.range (k + 1))).reverse)

#eval countdown! 3 -- [3, 2, 1, 0]
```

For `countdown! 3`, the macro computes the list `[0, 1, 2, 3]` itself, and `Lean.quote` writes it into the code, which becomes `[0, 1, 2, 3].reverse`.
`countdown! 30` does not compile: the error appears in the editor, like a type error.

The argument has to be a literal.
With `def n := 3`, `countdown! n` is rejected, because a macro runs before any definition has a value: all it could see is the name `n`.

## The argument is pasted, not evaluated

`sq! e` puts the code `e` in two places, so `e` is evaluated twice when the program runs.
For `2 + 3`, nobody notices.
For a slow computation, or for an action with an effect, it matters.
A function has no such problem, because its argument is evaluated once, before the call.

A quotation can avoid the repetition with a `let`.

```lean
macro "sqOnce!" x:term:max : term => `(let v := $x; v * v)

#eval sqOnce! (2 + 3) -- 25
```

## Hygiene

`sqOnce!` introduces the name `v`.
What if the code that uses the macro has its own `v`?

```lean
def area (v : Nat) : Nat := sqOnce! (v + 1)

#eval area 4 -- 25
```

Nothing goes wrong: the `v` of the quotation and the `v` of `area` stay apart, because Lean renames the names that a quotation introduces.
This is called **hygiene**.
Macros that paste text, as in C, do not have it, and name clashes are a classic source of bugs there.

## Why `term:max`

The precedence of an argument decides how much code the macro takes.

```lean
macro "sqWide!" x:term : term => `($x * $x)

#eval sq! 2 + 3     -- 7
#eval sqWide! 2 + 3 -- 25
```

`sq!` takes `2`, and the result is `(2 * 2) + 3`.
`sqWide!` accepts any term, so it takes `2 + 3` whole.
An argument at `max` makes a macro read like a function call, which is what most readers expect.
Arguments that are closed off by a keyword on each side, as in `clamp … within … upto …`, can be plain `term`.

## Other kinds of arguments

| in `syntax` | matches          | read with    |
| ----------- | ---------------- | ------------ |
| `term`      | any expression   |              |
| `num`       | a number literal | `.getNat`    |
| `str`       | a string literal | `.getString` |
| `ident`     | a name           | `.getId`     |

```lean
syntax "shout! " str : term

macro_rules
  | `(shout! $s) => `($(Lean.quote s.getString.toUpper))

#eval shout! "hello" -- "HELLO"
```

The upper-case string is computed when the file is compiled, and the program only contains `"HELLO"`.

## Macros that are not terms

The word after the last colon says where the new syntax may appear.
With `command`, a macro produces a declaration, and with `tactic`, a step of a proof.

```lean
macro "const! " n:ident " := " v:term : command => `(def $n : Nat := $v)

const! answer := 42

#eval answer -- 42

macro "obvious" : tactic => `(tactic| first | rfl | decide)

example : 2 + 2 = 4 := by obvious
example : 3 < 5 := by obvious
```

`first | a | b` is a tactic that tries `a`, and then `b` if `a` fails.

## Function or macro

| use a function when                     | use a macro when                                 |
| --------------------------------------- | ------------------------------------------------ |
| the work is done on values              | the work is done on the shape of the code        |
| the arguments can be evaluated first    | an argument must not be evaluated, or not always |
| you want a type that documents the call | you want new syntax, or a check at compile time  |

A function is easier to read, to test and to pass around, so reach for a macro only when a function cannot do the job.
Much of Lean itself is built from macros: `if … then … else`, list literals and `do` blocks are all syntax that expands to function calls.
