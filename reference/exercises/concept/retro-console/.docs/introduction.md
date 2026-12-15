# Introduction

`Nat` and `Int` can hold numbers of any size.
Computers, file formats and network protocols often work with numbers of a fixed size instead, such as a single byte.
Lean has a type for each of the common sizes.

## Unsigned integers

| Type     | Bits | Values                  |
| -------- | ---- | ----------------------- |
| `UInt8`  | 8    | `0` to `255`            |
| `UInt16` | 16   | `0` to `65535`          |
| `UInt32` | 32   | `0` to `4294967295`     |
| `UInt64` | 64   | `0` to `2^64 - 1`       |

Arithmetic on these types wraps around: going past the largest value starts again from `0`, and going below `0` starts again from the largest value.

```lean
#eval (255 : UInt8) + 1 -- 0
#eval (0 : UInt8) - 1   -- 255
#eval (200 : UInt8) * 2 -- 144
```

`200 * 2` is `400`, and `400 - 256` is `144`.
In general, the result is the remainder of the true result divided by `256`, the number of values of a `UInt8`.

## Signed integers

`Int8`, `Int16`, `Int32` and `Int64` can also hold negative numbers.
An `Int8` goes from `-128` to `127`, and it wraps around too.

```lean
#eval (-1 : Int8)        -- -1
#eval (127 : Int8) + 1   -- -128
```

## Hexadecimal and binary literals

Fixed-width numbers are often written in base 16, with the prefix `0x`, or in base 2, with the prefix `0b`.
These literals work for every number type, including `Nat`.

```lean
#eval (0xFF : UInt8)  -- 255
#eval (0b101 : UInt8) -- 5
#eval (0x1F : Nat)    -- 31
```

## Converting

`toNat` turns any fixed-width unsigned number into a `Nat`, and `toInt` turns a signed one into an `Int`.
Conversions to a smaller type wrap around.

```lean
#eval (200 : UInt8).toNat          -- 200
#eval (300 : Nat).toUInt8          -- 44
#eval (200 : UInt8).toUInt16 + 100 -- 300
#eval (200 : UInt8).toInt8         -- -56
#eval (-56 : Int8).toInt           -- -56
```

Converting a `UInt8` to an `Int8` keeps the same 8 bits, but reads them as a signed number.

## When to use them

Use `Nat` and `Int` for ordinary counting and arithmetic: they never overflow.
Use fixed-width types when the size is part of the problem, such as bytes in a file, colours, or emulating hardware.
