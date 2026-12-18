# Introduction

A number in a computer is a row of bits.
Bitwise operations work on those bits directly, which is how programs pack several small values into one number, set flags, or read binary file formats.

## Bitwise operators

| operator | meaning                                 | example                                |
| -------- | --------------------------------------- | -------------------------------------- |
| `&&&`    | and: a bit is `1` if it is `1` in both  | `0b1100 &&& 0b1010 = 0b1000`           |
| `\|\|\|` | or: a bit is `1` if it is `1` in either | `0b1100 \|\|\| 0b1010 = 0b1110`        |
| `^^^`    | xor: a bit is `1` if the bits differ    | `0b1100 ^^^ 0b1010 = 0b0110`           |
| `~~~`    | not: every bit is flipped               | `~~~(0b00001111 : UInt8) = 0b11110000` |
| `<<<`    | shift left: bits move to the left       | `0b0011 <<< 2 = 0b1100`                |
| `>>>`    | shift right: bits move to the right     | `0b1100 >>> 2 = 0b0011`                |

```lean
#eval (0b1100 : UInt8) &&& 0b1010 -- 8
#eval (0b1100 : UInt8) ||| 0b1010 -- 14
#eval (0b1100 : UInt8) ^^^ 0b1010 -- 6
#eval ~~~(0b00001111 : UInt8)     -- 240
#eval (0b0011 : UInt8) <<< 2      -- 12
#eval (0b1100 : UInt8) >>> 2      -- 3
```

Shifting left by `n` multiplies by `2^n`, and shifting right by `n` divides by `2^n`, rounding down.
On a fixed-width number, bits that are shifted past the edge are lost.
This holds for `n` smaller than the number of bits: a larger `n` wraps around too, so `(1 : UInt8) <<< 8` is `1`, not `0`.

These operators work on `Nat` and on all fixed-width integer types, except `~~~`, which needs a fixed width to know how many bits to flip.

## Masks

A mask is a number whose `1` bits select the part of another number that you care about.
`&&&` with a mask keeps only those bits.

```lean
#eval (0x1234 : UInt16) &&& 0x00FF -- 52
#eval ((0x1234 : UInt16) >>> 8) &&& 0x00FF -- 18
```

`0x34` is `52` and `0x12` is `18`: the mask `0x00FF` keeps the lowest 8 bits.
Shifting first moves other bits into that position.

`|||` with a mask sets bits, and `^^^` with a mask flips them.

```lean
#eval (0b0001 : UInt8) ||| 0b0100 -- 5
#eval (0b0101 : UInt8) ^^^ 0b0100 -- 1
```

## Testing a bit

`Nat.testBit n i` tells you whether bit `i` of `n` is `1`, counting from `0` at the right.

```lean
#eval Nat.testBit 0b0101 0 -- true
#eval Nat.testBit 0b0101 1 -- false
```

For an unsigned fixed-width number, convert it with `toNat` first, or test with a mask: `x &&& (1 <<< i) != 0`.
