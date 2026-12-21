# About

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

## Postfix operators

`postfix` declares an operator that stands after its argument.

```lean
def square (n : Nat) : Nat := n * n

postfix:100 "²" => square

#eval 3² + 1 -- 10
```

## Operators that do not chain

`infix`, without `l` or `r`, declares an operator that does not group at all: `a ≈≈ b ≈≈ c` is a syntax error.
This suits comparisons, where a chain has no clear meaning.

```lean
def sameTen (a b : Nat) : Bool := a / 10 == b / 10

infix:50 " ≈≈ " => sameTen

#eval 12 ≈≈ 17 -- true
```

## How the shorthands are built

`infixl`, `infixr`, `prefix` and `postfix` are shorthands for `notation` with precedences on its parts.
A precedence after the word `notation` is that of the whole expression, and a precedence after an argument is the lowest one that the argument may have.

```lean
notation:65 a " ⊕⊕⊕ " b:66 => average a b

#eval 2 ⊕⊕⊕ 4 ⊕⊕⊕ 10 -- 6
```

The right argument must be at `66` or above, so it cannot be another `⊕⊕⊕` at `65`, and the operator groups to the left.
This is exactly what `infixl:65` writes for you.

## Notation and overloading

A notation is one fixed expansion.
`infixl:65 " ⊕⊕ " => average` only ever means `average`, a function on `Nat`.

To give an operator a meaning that depends on the type, point it at a method of a type class, and write instances.
This is how `+` works: it is notation for `HAdd.hAdd`, and each type has its instance.

## Limiting where a notation applies

A notation holds from its declaration to the end of the file, and in every file that imports it.
`local` keeps it inside the current section, namespace or file.
`scoped` ties it to a namespace: it only applies where the namespace is open.

```lean
namespace Shop

scoped infixl:70 " ⊗⊗ " => Nat.mul

#eval 2 ⊗⊗ 3 -- 6

end Shop

open Shop in
#eval 4 ⊗⊗ 5 -- 20
```

Outside of `Shop`, without the `open`, `⊗⊗` is not an operator.

## Reading unfamiliar notation

`#check` prints an expression with notations, as it was written.
`set_option pp.notation false in` before it shows the functions behind them.

```lean
set_option pp.notation false in
#check 2 ↑↑ 3 -- power 2 3 : Nat
```
