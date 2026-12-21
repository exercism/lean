# About

`Nat` and `Int` can hold numbers of any size.
That is convenient, and it is not how a computer stores numbers.
Memory comes in fixed pieces: a **byte** is eight **bits**, and a number that is stored in one byte cannot be larger than what eight bits can express.

Files, network messages, images and hardware all work with numbers of a fixed size.
Lean has a type for each of the common sizes.
If you know C, Java or Rust, these are their integer types.
If you know Python or JavaScript, the surprise is what happens at the limit.

## Unsigned integers

An **unsigned** integer has no sign: it starts at `0`.
With `n` bits, there are `2 ^ n` different values.

| type     | bits | values              |
| -------- | ---- | ------------------- |
| `UInt8`  | 8    | `0` to `255`        |
| `UInt16` | 16   | `0` to `65535`      |
| `UInt32` | 32   | `0` to `4294967295` |
| `UInt64` | 64   | `0` to `2 ^ 64 - 1` |

A literal becomes one of these types when the type says so, as in `(200 : UInt8)`.

## Wrapping around

What is `255 + 1` in a `UInt8`?
The answer needs nine bits, and there are only eight.
Lean does not report an error, and it does not make the number bigger.
The result **wraps around**: going past the largest value starts again from `0`, and going below `0` starts again from the largest value.

```lean
#eval (255 : UInt8) + 1 -- 0
#eval (0 : UInt8) - 1   -- 255
#eval (200 : UInt8) * 2 -- 144
```

Think of the mileage counter of an old car, which shows `99999` and then `00000`, or of a clock, where three hours after eleven is two.

In general, the result is the remainder of the true result divided by the number of values of the type.
`200 * 2` is `400`, and the remainder of `400` divided by `256` is `144`.

Compare this with `Nat`, where a subtraction stops at `0`.
On a `UInt8`, `0 - 1` goes all the way round, to `255`.

Wrapping can be put to use.
When a sum of two unsigned numbers is smaller than one of them, it must have wrapped.

```lean
#eval (200 : UInt8) + 100                 -- 44
#eval (200 : UInt8) + 100 < (200 : UInt8) -- true
```

## Signed integers

`Int8`, `Int16`, `Int32` and `Int64` can also hold negative numbers.
They have the same number of values as the unsigned types, with half of them below zero: an `Int8` goes from `-128` to `127`.
They wrap around too, from the largest value to the smallest.

```lean
#eval (-1 : Int8)      -- -1
#eval (127 : Int8) + 1 -- -128
```

## Converting

Lean never converts between number types by itself, so each conversion is a function.
`toNat` turns any unsigned fixed-width number into a `Nat`, and `toInt` turns a signed one into an `Int`.
These always keep the value, because the target has room for everything.

```lean
#eval (200 : UInt8).toNat          -- 200
#eval (-56 : Int8).toInt           -- -56
#eval (200 : UInt8).toUInt16 + 100 -- 300
```

In the last line, the number is first moved to a wider type, where `300` fits.

A conversion to a smaller type cannot keep every value, so it wraps around.

```lean
#eval (300 : Nat).toUInt8 -- 44
```

Converting between a signed and an unsigned type of the same size keeps the same bits, and reads them in the other way.
The values from `128` to `255` of a `UInt8` are the negative values of an `Int8`.

```lean
#eval (200 : UInt8).toInt8 -- -56
#eval (127 : UInt8).toInt8 -- 127
#eval (255 : UInt8).toInt8 -- -1
```

## Hexadecimal and binary literals

Fixed-width numbers are often written in base 16, with the prefix `0x`, or in base 2, with the prefix `0b`.
These literals work for every number type, including `Nat`.

```lean
#eval (0xFF : UInt8)  -- 255
#eval (0b101 : UInt8) -- 5
#eval (0x1F : Nat)    -- 31
```

One hexadecimal digit stands for four bits, so a byte is two digits, from `0x00` to `0xFF`.

## When to use them

Use `Nat` and `Int` for ordinary counting and arithmetic: they never overflow.
Use fixed-width types when the size is part of the problem, such as bytes in a file, colors, or the registers of a machine.

## Why `200` becomes `-56`: two's complement

The eight bits of `200` are `11001000`.
As an unsigned number, the leftmost bit counts for `128`.
As a signed number, the same bit counts for `-128`, and all the others count as before.

| bit value as `UInt8` | 128  | 64  | 32  | 16  | 8   | 4   | 2   | 1   |
| -------------------- | ---- | --- | --- | --- | --- | --- | --- | --- |
| bit value as `Int8`  | -128 | 64  | 32  | 16  | 8   | 4   | 2   | 1   |
| bits of `200`        | 1    | 1   | 0   | 0   | 1   | 0   | 0   | 0   |

So the unsigned reading is `128 + 64 + 8 = 200`, and the signed reading is `-128 + 64 + 8 = -56`.
This way of storing negative numbers is called **two's complement**, and almost every computer uses it, because the same circuit then adds signed and unsigned numbers.

## Division

Division and remainder do not wrap: they round toward zero, and dividing by zero gives `0`, as on `Nat`.

```lean
#eval (7 : UInt8) / 2 -- 3
#eval (-7 : Int8) / 2 -- -3
#eval (7 : UInt8) / 0 -- 0
```

## `USize`

`USize` is as wide as a memory address of the computer that runs the program: 64 bits on most machines today.
Lean uses it for the sizes and indices of arrays in compiled code.

## Literals that do not fit

A literal that is too large for its type wraps around as well.

```lean
#eval (256 : UInt8) -- 0
#eval (300 : UInt8) -- 44
```
