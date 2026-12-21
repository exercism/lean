# About

`Nat` and `Int` only hold whole numbers.
For numbers with a fractional part, such as `2.5`, Lean has the type `Float`.

Many languages have one number type, or convert between their number types without being asked.
Lean does neither: a `Float` is its own type, and a whole number only becomes a `Float` when you say so.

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

The first line divides two `Nat`s, because neither literal has a decimal point.
In the last line, the note `(7 : Float)` makes the `7` a `Float`, and Lean then reads the `2` as a `Float` too.

A `Float` can be negative, and subtraction does not stop at zero.

```lean
#eval 2.0 - 5.0 -- -3.000000
```

## From whole numbers to `Float`

A literal can be read as a `Float`, but a value that already is a `Nat` cannot be used as one.
`Nat.toFloat` and `Int.toFloat` do the conversion.
With dot notation, `n.toFloat` means the same as `Nat.toFloat n`.

```lean
def halfOf (n : Nat) : Float :=
  n.toFloat / 2

#eval halfOf 5 -- 2.500000
```

Without the `.toFloat`, Lean rejects `n / 2` here: it is a `Nat`, and the function promises a `Float`.

## Rounding

`floor` rounds down, `ceil` rounds up, and `round` rounds to the nearest whole number.
The result is still a `Float`.

```lean
#eval (2.7 : Float).floor -- 2.000000
#eval (2.1 : Float).ceil  -- 3.000000
#eval (2.5 : Float).round -- 3.000000
```

To get a `Nat` back, use `toUInt64` and then `toNat`.
`toUInt64` gives a whole number of another type, `UInt64`, which a later concept covers.
It drops the fractional part, and gives `0` for negative numbers.

```lean
#eval (3.0 : Float).ceil.toUInt64.toNat -- 3
#eval (2.7 : Float).toUInt64.toNat      -- 2
```

## Floats are approximate

A `Float` stores numbers in binary, with a limited number of digits.
Many decimal numbers, such as `0.1`, cannot be stored exactly, in the same way that `1/3` cannot be written exactly with decimal digits.
This leads to small rounding errors.

```lean
#eval 0.1 + 0.2 == 0.3 -- false
```

Because of this, avoid comparing `Float` results with `==`, unless you know the numbers are exact.

A common way out is to ask whether two numbers are close enough.

```lean
def closeTo (a b : Float) : Bool :=
  (a - b).abs < 0.000001

#eval closeTo (0.1 + 0.2) 0.3 -- true
```

## More functions

```lean
#eval Float.sqrt 16.0      -- 4.000000
#eval (2.0 : Float) ^ 10.0 -- 1024.000000
#eval (-2.5 : Float).abs   -- 2.500000
#eval Float.floor (-2.5)   -- -3.000000
```

## Special values

Dividing a `Float` by zero is not an error.
The result is one of three special values: infinity, negative infinity, or `NaN`, which means "not a number".

```lean
#eval 1.0 / 0.0                        -- inf
#eval -1.0 / 0.0                       -- -inf
#eval 0.0 / 0.0                        -- NaN
#eval (0.0 / 0.0 : Float) == 0.0 / 0.0 -- false
```

`NaN` is not equal to anything, not even to itself.
`isNaN` and `isInf` test for these values.

## Showing a `Float`

`toString` gives the same six digits as `#eval`.

```lean
#eval toString (2.5 : Float)    -- "2.500000"
#eval s!"{(1.0 : Float) / 3.0}" -- "0.333333"
```

## How exact is a `Float`?

A `Float` is the 64-bit floating-point number of most languages (`float` in Python, `number` in JavaScript, `double` in Java).
It holds about 15 to 17 significant decimal digits.
Whole numbers are exact up to `2 ^ 53`, and beyond that not every whole number can be stored.
