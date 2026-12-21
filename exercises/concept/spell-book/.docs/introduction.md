# Introduction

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
