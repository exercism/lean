# About

A number in a computer is a row of bits, each of them `0` or `1`.
The byte `0b00000101` is the number `5`: from the right, the bits count for `1`, `2`, `4`, `8` and so on, and `5` is `4 + 1`.

Arithmetic treats the row as one number.
**Bitwise operations** work on the bits themselves.
That is how programs pack several small values into one number, keep eight yes-or-no flags in one byte, and read binary file formats.

The examples below write numbers in binary, with the prefix `0b`, or in hexadecimal, with the prefix `0x`.
One hexadecimal digit stands for four bits, so `0xFF` is eight `1` bits.
Lean still shows results in decimal.

## Combining bits

Three operators combine two numbers bit by bit: the bit at each position of the result depends only on the two bits at that position.

| operator | name | a bit of the result is `1` when…          |
| -------- | ---- | ----------------------------------------- |
| `&&&`    | and  | it is `1` in both numbers                 |
| `\|\|\|` | or   | it is `1` in at least one of the numbers  |
| `^^^`    | xor  | it is `1` in exactly one of the numbers   |

Here are all three on the same two numbers:

| expression          | bits   | value |
| ------------------- | ------ | ----- |
| `a`                 | `1100` | `12`  |
| `b`                 | `1010` | `10`  |
| `a &&& b`           | `1000` | `8`   |
| `a \|\|\| b`        | `1110` | `14`  |
| `a ^^^ b`           | `0110` | `6`   |

```lean
#eval (0b1100 : UInt8) &&& 0b1010 -- 8
#eval (0b1100 : UInt8) ||| 0b1010 -- 14
#eval (0b1100 : UInt8) ^^^ 0b1010 -- 6
```

They are the `&&`, `||` and `^^` of `Bool`, applied to every pair of bits at once, and written with three characters.

`~~~` takes one number and flips every bit.

```lean
#eval ~~~(0b00001111 : UInt8) -- 240
```

The result is `0b11110000`, which is `240`.
`~~~` needs to know how many bits there are, so it works on the fixed-width types, and not on `Nat`.

## Shifting

`<<<` moves all the bits to the left, and fills up with zeros on the right.
`>>>` moves them to the right, and the bits that fall off the right end are gone.

| expression         | bits       | value |
| ------------------ | ---------- | ----- |
| `0b0011`           | `00000011` | `3`   |
| `0b0011 <<< 2`     | `00001100` | `12`  |
| `0b1100 >>> 2`     | `00000011` | `3`   |
| `0b0110 >>> 2`     | `00000001` | `1`   |

```lean
#eval (0b0011 : UInt8) <<< 2 -- 12
#eval (0b1100 : UInt8) >>> 2 -- 3
#eval (0b0110 : UInt8) >>> 2 -- 1
```

Shifting left by `n` multiplies by `2 ^ n`, and shifting right by `n` divides by `2 ^ n`, rounding down.
In decimal, the same thing happens when you add a zero at the end of a number, or strike its last digit.

On a fixed-width number, bits that are shifted past the left edge are lost too.
To keep them, convert to a wider type before the shift.

```lean
#eval (0xFF : UInt8) <<< 4          -- 240
#eval (0xFF : UInt8).toUInt16 <<< 4 -- 4080
```

## Masks

A **mask** is a number whose `1` bits mark the part of another number that you care about.
What happens to the marked bits depends on the operator.

| operation      | effect on the bits that the mask marks | on the other bits |
| -------------- | -------------------------------------- | ----------------- |
| `x &&& mask`   | kept                                   | cleared to `0`    |
| `x \|\|\| mask` | set to `1`                            | kept              |
| `x ^^^ mask`   | flipped                                | kept              |

`&&&` with a mask cuts a piece out of a number.

```lean
#eval (0x1234 : UInt16) &&& 0x00FF -- 52
```

`0x1234` has sixteen bits, and the mask `0x00FF` marks the lowest eight.
What is left is `0x34`, which is `52`.

To get at a piece that is not at the right end, shift it there first, and then mask.

```lean
#eval ((0x1234 : UInt16) >>> 8) &&& 0x00FF -- 18
```

The shift turns `0x1234` into `0x0012`, which is `18`.

Going the other way, shifts and `|||` put pieces together into one number.

```lean
#eval ((0x12 : UInt16) <<< 8) ||| 0x34 -- 4660
```

The shift makes room on the right, eight zero bits, and `|||` drops the second piece into that room.
`4660` is `0x1234`.

`|||` and `^^^` with a mask set and flip single bits.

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

```lean
def isSet (x : UInt8) (i : UInt8) : Bool :=
  x &&& (1 <<< i) != 0

#eval isSet 0b0101 2 -- true
#eval isSet 0b0101 1 -- false
```

## Shifting by too much

A shift by the width of the type or more wraps around: `(1 : UInt8) <<< 8` is `1`, not `0`, because the shift amount is taken modulo `8`.

```lean
#eval (1 : UInt8) <<< 8 -- 1
#eval (1 : UInt8) <<< 9 -- 2
```

## Bitwise operators on `Nat`

All the operators except `~~~` work on `Nat` as well.
A `Nat` has no width, so a left shift never loses a bit.

```lean
#eval 1 <<< 70  -- 1180591620717411303424
#eval 12 &&& 10 -- 8
```

## Tricks worth knowing

```lean
#eval (0b0110 : UInt8) &&& 1           -- 0
#eval (0b10110 : UInt8) &&& ~~~0b00100 -- 18
#eval (20 : UInt8) ^^^ 20              -- 0
#eval (37 : UInt8) ^^^ 99 ^^^ 99       -- 37
```

The lowest bit says whether a number is odd.
`&&&` with a flipped mask clears the marked bits.
A number xor itself is `0`, so applying the same xor twice gives the number back, which is the heart of many simple ciphers.

## Precedence

The bitwise operators bind in an order that is easy to get wrong, and comparisons bind more loosely than you may expect.
When two different operators meet, use parentheses.
