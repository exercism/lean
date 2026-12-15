# Introduction

In Lean, the arithmetic and comparison operators are methods of type classes.
`a + b` is a call to the `add` method of the `Add` class, for the type of `a` and `b`.
So you can make an operator work for your own type by writing an instance.

## Arithmetic operators

Each operator has its own class:

| Operator | Class | Method |
| -------- | ----- | ------ |
| `a + b`  | `Add` | `add`  |
| `a - b`  | `Sub` | `sub`  |
| `a * b`  | `Mul` | `mul`  |
| `a / b`  | `Div` | `div`  |
| `a % b`  | `Mod` | `mod`  |
| `-a`     | `Neg` | `neg`  |

```lean
structure Money where
  cents : Int
  deriving Repr, BEq

instance : Add Money where
  add a b := { cents := a.cents + b.cents }

instance : Neg Money where
  neg a := { cents := -a.cents }

def lunch : Money := { cents := 850 }
def snack : Money := { cents := 275 }

#eval lunch + snack -- { cents := 1125 }
#eval -snack        -- { cents := -275 }
```

## Mixing types

`Add`, `Mul` and the others combine two values of the same type.
Sometimes the two sides have different types: you can multiply a number of days by an amount of money, but not an amount of money by another amount of money.

For that, each operator with two sides also has a heterogeneous class, whose name starts with `H`.
`HMul α β γ` says that multiplying an `α` by a `β` gives a `γ`.

```lean
instance : HMul Nat Money Money where
  hMul n m := { cents := n * m.cents }

#eval 5 * lunch -- { cents := 4250 }
```

The order matters: this instance is for a number times an amount, so `lunch * 5` would need its own instance, `HMul Money Nat Money`.

The other heterogeneous classes are `HAdd`, `HSub`, `HDiv` and `HMod`.
In fact, `+` always uses `HAdd`, and an `Add` instance is a shortcut for the common case in which all three types are the same.

## Number literals

A literal such as `0` is a call to the `OfNat` class.
`OfNat Money 0` says what `0` means for `Money`.

```lean
instance : OfNat Money 0 where
  ofNat := { cents := 0 }

#eval lunch + 0 -- { cents := 850 }
#eval (0 : Money) -- { cents := 0 }
```

Without that instance, `(0 : Money)` is an error.

## Equality

`==` is the `beq` method of `BEq`, so `deriving BEq` or a hand-written instance makes it work too.

```lean
#eval lunch + snack == { cents := 1125 } -- true
```
