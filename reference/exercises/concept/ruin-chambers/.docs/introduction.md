# Introduction

The constructors of an enumeration carry no data.
In general, each constructor of an `inductive` type can carry its own data.

```lean
inductive Payment where
  | cash
  | card (last4 : Nat)
  | voucher (code : String) (value : Nat)
  deriving Repr, BEq
```

A `Payment` is one of three shapes:

- `cash`, with no data,
- `card`, with the last four digits of the card,
- `voucher`, with a code and a value.

This kind of type is sometimes called a sum type, or a tagged union.
It is the natural way to model something that can be one of several things.

## Creating values

A constructor with data is used like a function.

```lean
def p1 : Payment := Payment.card 1234
def p2 : Payment := .voucher "SPRING" 20
def p3 : Payment := .cash
```

## Getting the data back

`match` is the way to get the data out of a value.
A constructor pattern gives a name to each piece of data.

```lean
def describe (payment : Payment) : String :=
  match payment with
  | .cash => "paid in cash"
  | .card last4 => s!"paid with card ending in {last4}"
  | .voucher code _ => s!"paid with voucher {code}"

#eval describe p1 -- "paid with card ending in 1234"
#eval describe p2 -- "paid with voucher SPRING"
```

As with enumerations, Lean checks that every constructor is handled.

## Combining types

The data of a constructor can be of any type, including a structure or another inductive type.

```lean
structure Item where
  name : String
  price : Nat
  deriving Repr, BEq

inductive Sale where
  | single (item : Item)
  | bundle (first second : Item) (discount : Nat)
  deriving Repr, BEq

def total (sale : Sale) : Nat :=
  match sale with
  | .single item => item.price
  | .bundle a b discount => a.price + b.price - discount

#eval total (.bundle ⟨"pen", 3⟩ ⟨"pad", 5⟩ 2) -- 6
```
