# Introduction

`+` adds two `Nat`s, two `Int`s and two `Float`s, and each time it is a different operation.
How does one symbol do the work of three functions?

You have seen the mechanism already.
In Lean, the arithmetic and comparison operators are methods of type classes.
`a + b` is a call to the `add` method of the class `Add`, for the type of `a` and `b`.

So there is nothing special about the types of the library.
You make an operator work for your own type in the same way: by writing an instance.
This is called **operator overloading**.

## Arithmetic operators

Each operator has its own class:

| operator | class | method |
| -------- | ----- | ------ |
| `a + b`  | `Add` | `add`  |
| `a - b`  | `Sub` | `sub`  |
| `a * b`  | `Mul` | `mul`  |
| `a / b`  | `Div` | `div`  |
| `a % b`  | `Mod` | `mod`  |
| `-a`     | `Neg` | `neg`  |

Here is a type for amounts of money, with addition and negation.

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

Inside the instance, `a.cents + b.cents` is an addition of two `Int`s, which uses the `Add` instance of `Int`.
The new `+` for `Money` is built from the `+` that already exists.

Only the operators with an instance work.
`lunch * snack` is an error, and that is as it should be: money times money means nothing.

## Mixing types

`Add`, `Mul` and the others combine two values of the same type, and give a value of that type.
Sometimes the two sides have different types: you can multiply an amount of money by a number of days, but not by another amount of money.

For that, each operator with two sides also has a **heterogeneous** class, whose name starts with `H`.
`HMul α β γ` says that multiplying an `α` by a `β` gives a `γ`.
Its method is called `hMul`.

```lean
instance : HMul Nat Money Money where
  hMul n m := { cents := n * m.cents }

#eval 5 * lunch -- { cents := 4250 }
```

~~~~exercism/caution
The order of the types is the order of the two sides.
This instance is for a number times an amount, so `lunch * 5` is still an error: it would need its own instance, `HMul Money Nat Money`.
~~~~

The other heterogeneous classes are `HAdd`, `HSub`, `HDiv` and `HMod`.

## Number literals

Even a literal is a call to a class.
`0` is a `Nat` by default, but with the right instance it can be a value of another type.
`OfNat Money 0` says what `0` means for `Money`.

```lean
instance : OfNat Money 0 where
  ofNat := { cents := 0 }

#eval lunch + 0   -- { cents := 850 }
#eval (0 : Money) -- { cents := 0 }
```

Without that instance, `(0 : Money)` is an error.
The instance is for the literal `0` only: `(1 : Money)` is still an error.

## Equality

`==` is the `beq` method of `BEq`, so `deriving BEq` or a hand-written instance makes it work too.

```lean
#eval lunch + snack == { cents := 1125 } -- true
```
