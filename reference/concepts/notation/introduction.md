# Introduction

Operator overloading lets you reuse `+` and `*` for your own types.
Lean also lets you invent new operators and notations, with symbols of your choice.

## Infix operators

`infixl` declares an operator that sits between its two arguments, and stands for a function of two arguments.

```lean
def average (a b : Nat) : Nat := (a + b) / 2

infixl:65 " ⊕⊕ " => average

#eval 4 ⊕⊕ 10 -- 7
```

The number after the colon is the precedence: operators with a higher precedence bind more tightly.
`+` and `-` have precedence `65`, and `*` and `/` have precedence `70`, which is why `1 + 2 * 3` is `7`.

The `l` in `infixl` means that the operator groups to the left: `a ⊕⊕ b ⊕⊕ c` is `(a ⊕⊕ b) ⊕⊕ c`.
`infixr` groups to the right instead, as powers do.

```lean
#eval 2 ⊕⊕ 4 ⊕⊕ 10 -- 6

def power (a b : Nat) : Nat := a ^ b

infixr:75 " ↑↑ " => power

#eval 2 ↑↑ 3 ↑↑ 2 -- 512
```

`2 ↑↑ 3 ↑↑ 2` is `2 ↑↑ (3 ↑↑ 2)`, which is `2 ^ 9`.

## Prefix and postfix operators

`prefix` declares an operator before its argument, and `postfix` an operator after it.
Precedence `100` makes them bind more tightly than every arithmetic operator (`*` is `70`), but less tightly than function application, so `√√ double 5` is `√√ (double 5)`.
Lean also has a precedence `max`, which is for function application itself, so an operator should not use it.

```lean
def double (n : Nat) : Nat := 2 * n

prefix:100 "√√" => double

#eval √√5 + 1      -- 11
#eval √√ double 5  -- 20

def square (n : Nat) : Nat := n * n

postfix:100 "²" => square

#eval 3² + 1 -- 10
```

## `notation`

`notation` describes a whole pattern of symbols and arguments.

```lean
notation "‖" x "‖" => Int.natAbs x

#eval ‖(-7 : Int)‖ + 1 -- 8
```

The strings are the fixed symbols, and the names stand for the arguments.

## Choosing symbols

Notation makes code shorter, but only readers who know it can read it.
Use it for symbols that are standard in a field, such as `∘` for composition, or for operations that a program uses everywhere.
Editors with Lean support can type most Unicode symbols: `⊞` is `\boxplus`, and `⟪` and `⟫` are `\<<` and `\>>`.
