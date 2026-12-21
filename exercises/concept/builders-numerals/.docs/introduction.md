# Introduction

In most languages, the set of operators is fixed.
At best, a type can give its own meaning to an operator that already exists, as operator overloading does for `+` and `*`.
Lean also lets you invent operators and notations, with symbols of your choice.
In fact, `+`, `::` and `∘` are themselves declared in this way, in Lean's own library.

## Infix operators

`infixl` declares an operator that sits between its two arguments, and stands for a function of two arguments.

```lean
def average (a b : Nat) : Nat := (a + b) / 2

infixl:65 " ⊕⊕ " => average

#eval 4 ⊕⊕ 10 -- 7
```

Lean replaces `4 ⊕⊕ 10` by `average 4 10`: the operator is only another way to write the call.
The spaces inside the quotes tell Lean how to print the operator, with a space on each side.
They do not change what you may type.

## Precedence

The number after the colon is the **precedence**, which decides who gets an argument when two operators compete for it.
The operator with the higher precedence binds more tightly.

| operators            | precedence |
| -------------------- | ---------- |
| `==`, `<`, `≤`       | `50`       |
| `+`, `-`             | `65`       |
| `*`, `/`, `%`        | `70`       |
| `^`                  | `75`       |
| function application | `max`      |

This is why `1 + 2 * 3` is `7`: `*` takes the `2` before `+` can.
`⊕⊕` was declared at `65`, so `*` wins against it too.

```lean
#eval 4 ⊕⊕ 10 * 2 -- 12
```

This is `4 ⊕⊕ (10 * 2)`, the average of `4` and `20`.

## Grouping to the left or to the right

Precedence does not say what `a ⊕⊕ b ⊕⊕ c` means, where the same operator appears twice.
The `l` in `infixl` does: the operator groups to the left, so this is `(a ⊕⊕ b) ⊕⊕ c`.
`infixr` groups to the right instead, as powers do.

```lean
#eval 2 ⊕⊕ 4 ⊕⊕ 10 -- 6

def power (a b : Nat) : Nat := a ^ b

infixr:75 " ↑↑ " => power

#eval 2 ↑↑ 3 ↑↑ 2 -- 512
```

| expression     | read as          | steps                |
| -------------- | ---------------- | -------------------- |
| `2 ⊕⊕ 4 ⊕⊕ 10` | `(2 ⊕⊕ 4) ⊕⊕ 10` | `3 ⊕⊕ 10`, then `6`  |
| `2 ↑↑ 3 ↑↑ 2`  | `2 ↑↑ (3 ↑↑ 2)`  | `2 ↑↑ 9`, then `512` |

## Prefix operators

`prefix` declares an operator that stands before its single argument.

```lean
def double (n : Nat) : Nat := 2 * n

prefix:100 "√√" => double

#eval √√5 + 1     -- 11
#eval √√ double 5 -- 20
```

Precedence `100` is above every arithmetic operator, so `√√5 + 1` is `(√√5) + 1`.
It is below function application, so `√√ double 5` is `√√ (double 5)`.

~~~~exercism/caution
Do not give an operator the precedence `max`.
That level belongs to function application, and an operator that uses it reads its argument in surprising ways.
~~~~

## `notation`

`notation` describes a whole pattern of symbols and arguments, which need not be an operator.
The strings are the fixed symbols, and the names stand for the arguments.

```lean
notation "‖" x "‖" => Int.natAbs x

#eval ‖(-7 : Int)‖ + 1 -- 8
```

A notation can take several arguments, with symbols between them.

```lean
notation "⟦" lo " … " hi "⟧" => List.range' lo (hi - lo + 1)

#eval ⟦3 … 6⟧ -- [3, 4, 5, 6]
```

`List.range' start count` is the list of `count` numbers that begins at `start`.

## Choosing symbols

Notation makes code shorter, but only readers who know it can read it.
Use it for symbols that are standard in a field, such as `∘` for composition, or for operations that a program uses everywhere.
Editors with Lean support can type most Unicode symbols: `⊞` is `\boxplus`, and `⟪` and `⟫` are `\<<` and `\>>`.
