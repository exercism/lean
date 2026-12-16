# Introduction

`Nat` and `Int` only hold whole numbers.
For numbers with a fractional part, such as `2.5`, Lean has the type `Float`.

## Float literals

A number with a decimal point is a `Float`.
You can also write a power of ten with `e`: `1.5e3` is `1500.0`.

```lean
def price : Float := 2.5
def distance : Float := 1.5e3

#eval price    -- 2.500000
#eval distance -- 1500.000000
```

When Lean shows a `Float`, it shows six digits after the decimal point.

## Arithmetic

`Float` supports `+`, `-`, `*` and `/`.
Unlike `Nat` division, `Float` division keeps the fractional part.

```lean
#eval 7 / 2           -- 3
#eval 7.0 / 2.0       -- 3.500000
#eval (7 : Float) / 2 -- 3.500000
```

A `Float` can be negative, and subtraction does not stop at zero.

```lean
#eval 2.0 - 5.0 -- -3.000000
```

## From whole numbers to `Float`

Lean does not mix `Nat` and `Float` on its own.
`Nat.toFloat` and `Int.toFloat` turn a whole number into a `Float`.
When a function's name starts with the name of a value's type, you can also call it with a dot after the value: `n.toFloat` means the same as `Nat.toFloat n`.

```lean
def halfOf (n : Nat) : Float :=
  n.toFloat / 2

#eval halfOf 5 -- 2.500000
```

## Rounding

`floor` rounds down, `ceil` rounds up, and `round` rounds to the nearest whole number.
The result is still a `Float`.

```lean
#eval (2.7 : Float).floor -- 2.000000
#eval (2.1 : Float).ceil  -- 3.000000
#eval (2.5 : Float).round -- 3.000000
#eval Float.sqrt 16.0     -- 4.000000
```

To get a `Nat` back, use `toUInt64` and then `toNat`.
`toUInt64` gives a whole number of another type, `UInt64`, which a later concept covers.
`toUInt64` drops the fractional part, and gives `0` for negative numbers.

```lean
#eval (3.0 : Float).ceil.toUInt64.toNat -- 3
```

## Floats are approximate

A `Float` stores numbers in binary, with a limited number of digits.
Many decimal numbers, such as `0.1`, cannot be stored exactly.
This leads to small rounding errors.

```lean
#eval 0.1 + 0.2 == 0.3 -- false
```

Because of this, avoid comparing `Float` results with `==`, unless you know the numbers are exact.
