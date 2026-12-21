# About

Think of the ways to pay in a shop: in cash, by card, or with a voucher.
For a card, the shop notes the last four digits.
For a voucher, it notes a code and a value.
For cash, there is nothing to note.

A structure fits this badly.
It would need a field for the card digits, a field for the code and a field for the value, most of them unused most of the time, and nothing would stop a payment from being a card and a voucher at once.

What is needed is a type that is **one of several shapes**, where each shape carries its own data.
You already know the tool: `inductive`.
The constructors of an enumeration carry no data, but in general, each constructor can.

```lean
inductive Payment where
  | cash
  | card (last4 : Nat)
  | voucher (code : String) (value : Nat)
  deriving Repr, BEq
```

A `Payment` is exactly one of three shapes:

- `cash`, with no data,
- `card`, with the last four digits of the card,
- `voucher`, with a code and a value.

This kind of type is called a **sum type**, or a tagged union.
Most mainstream languages have no direct counterpart: they use a class with subclasses, or an object with a `kind` field, to say the same thing with less help from the compiler.

## Creating values

A constructor with data is used like a function: write its name, and then its arguments.

```lean
def p1 : Payment := Payment.card 1234
def p2 : Payment := .voucher "SPRING" 20
def p3 : Payment := .cash
```

As with enumerations, the short form with a leading dot works wherever Lean knows the type.

## Getting the data back

There is no `p1.last4`.
A payment may be cash, and then it has no digits to give.

`match` is the way to get the data out of a value.
A constructor pattern gives a name to each piece of data, and those names can be used in the result of that case, where the data is sure to exist.

```lean
def describe (payment : Payment) : String :=
  match payment with
  | .cash => "paid in cash"
  | .card last4 => s!"paid with card ending in {last4}"
  | .voucher code _ => s!"paid with voucher {code}"

#eval describe p1 -- "paid with card ending in 1234"
#eval describe p2 -- "paid with voucher SPRING"
```

The names in a pattern are yours to choose, and they are matched by position: the first name gets the first piece of data.
Use `_` for data that the result does not need.

As with enumerations, Lean checks that every constructor is handled.

A function can also build a new value from the pieces of an old one.

```lean
def addValue (payment : Payment) (extra : Nat) : Payment :=
  match payment with
  | .voucher code value => .voucher code (value + extra)
  | other => other

#eval addValue p2 5 -- Payment.voucher "SPRING" 25
#eval addValue p3 5 -- Payment.cash
```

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

Structures say "this **and** that", and inductive types say "this **or** that".
Between them, they can model almost any data.

## One idea behind many types

`inductive` is the general way to define a type, and the kinds of types that you already know are special cases of it.
An enumeration is an inductive type whose constructors carry no data.
A structure is an inductive type with a single constructor, which is called `mk` unless you name it.

`Bool` itself is defined in the library with the two constructors `false` and `true`.

The fields of a structure are the data of its constructor, so a structure can be built and matched like any other inductive type.

```lean
structure Coord where
  x : Int
  y : Int

def corner : Coord := Coord.mk 3 4

def sumOf (coord : Coord) : Int :=
  match coord with
  | .mk x y => x + y

#eval sumOf corner -- 7
```

A pair is such a structure too, with the fields `fst` and `snd`.

## Named arguments of constructors

The names of a constructor's data, such as `last4`, are the names of its parameters.
They can be used as named arguments when a value is created.

```lean
def p4 : Payment := .voucher (value := 5) (code := "MAY")

#eval describe p4 -- "paid with voucher MAY"
```

## Nested patterns

A pattern can look inside the data of a constructor, with a literal or with another constructor pattern.

```lean
def isFree (sale : Sale) : Bool :=
  match sale with
  | .single ⟨_, 0⟩ => true
  | _ => false

#eval isFree (.single ⟨"flyer", 0⟩) -- true
```

## Making impossible states impossible

The opening example is a rule of thumb for designing data.
When some combinations of fields make no sense, such as a cash payment with card digits, look for an inductive type that cannot express them.
Every function that receives the type is then spared a check, and a whole class of mistakes cannot be written down.
