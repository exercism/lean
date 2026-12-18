# Introduction

`notation` maps a pattern to a single expression.
A macro is more flexible: it is a small program that runs while Lean reads your code, and turns new syntax into ordinary Lean syntax.

## A first macro

`macro` declares new syntax, and what it expands to.

```lean
macro "sq!" x:term:max : term => `($x * $x)

#eval sq! 7       -- 49
#eval sq! (2 + 3) -- 25
```

- `"sq!"` is the new keyword.
- `x:term:max` says that an argument, called `x`, follows: a term at precedence `max`, such as a number, a name or an expression in parentheses.
- `: term` says that the whole thing is a term, so it can be used anywhere an expression can.
- `` `(…) `` is a quotation: the Lean code that `sq! …` is replaced with.
- `$x` inside the quotation is an antiquotation: it inserts the syntax of the argument.

`sq! (2 + 3)` becomes `(2 + 3) * (2 + 3)` before Lean compiles it.

## Several arguments

Arguments can be separated by keywords of your choice.
Each such word becomes a reserved word from then on, also in every file that imports this one.
If you picked `and`, for example, the function `and` could no longer be called by its name, so pick words that are not already names in Lean.

The example below uses `max a b`, which returns the larger of two values, and `min a b`, which returns the smaller.

```lean
macro "clamp " x:term " within " lo:term " upto " hi:term : term =>
  `(min (max $x $lo) $hi)

#eval clamp 15 within 0 upto 10 -- 10
```

## `syntax` and `macro_rules`

`syntax` declares the shape of new syntax, and `macro_rules` gives its expansion, case by case.
A rule's expansion can use the new syntax again, so the macro expands step by step.

`term,*` means any number of terms, separated by commas.
In a pattern, `$xs,*` matches the rest of them.

```lean
syntax "sum[" term,* "]" : term

macro_rules
  | `(sum[]) => `(0)
  | `(sum[$x]) => `($x)
  | `(sum[$x, $xs,*]) => `($x + sum[$xs,*])

#eval sum[1, 2, 3] -- 6
#eval sum[]        -- 0
```

`sum[1, 2, 3]` becomes `1 + sum[2, 3]`, then `1 + (2 + sum[3])`, and finally `1 + (2 + 3)`.

## Macros that compute

A macro can look at its arguments.
`num` matches a number literal, and `getNat` reads its value.
`Lean.Macro.throwError` reports an error at compile time.
Inside a quotation, `$(e)` inserts syntax computed by `e`, and `Lean.quote` turns a value, here a list, into the syntax that writes it.
The case's body can be a `do` block, as in loops, but without `Id.run`: Lean runs it when it expands the macro.
`List.range n` is the list of the numbers from `0` to `n - 1`.

```lean
syntax "countdown!" num : term

macro_rules
  | `(countdown! $n) => do
    let k := n.getNat
    if k > 10 then Lean.Macro.throwError "countdowns start at 10 or less"
    `($(Lean.quote (List.range (k + 1))).reverse)

#eval countdown! 3 -- [3, 2, 1, 0]
```

## Hygiene

Names introduced inside a quotation cannot clash with names in the code that uses the macro.
Lean renames them automatically: this is called hygiene.
