# About

Picture a row of seven lamps, each of them on or off.
One bit per lamp is all it takes to describe the row, so seven bits are enough.

The fixed-width integers do not fit well.
A `UInt8` has eight bits, a `UInt16` has sixteen, and no type has seven.
You could use a `UInt8` and promise never to touch the eighth bit, but the compiler knows nothing about that promise, and `~~~` would break it right away by flipping all eight.

A **bit vector** has exactly as many bits as you ask for.
`BitVec w` is the type of the sequences of `w` bits, for any number `w`, which is called the **width**.
A `BitVec 7` is a row of seven bits, and a `BitVec 3` is a row of three.

The width is a part of the type, in the same way that the length is a part of the type of a `Vector`.
So the compiler knows how many bits there are, and every operation respects that number.

## Literals

A bit vector literal is a number, then `#`, then the width.
The number can be written in any notation: `5#8`, `0b101#8` and `0x5#8` are the same eight bits.

`#eval` always shows a bit vector in hexadecimal, followed by the width.

```lean
#eval 5#8         -- 0x05#8
#eval 0b0000101#7 -- 0x05#7
#eval 0xFF#12     -- 0x0ff#12
```

~~~~exercism/note
One hexadecimal digit stands for four bits, so a result is easy to turn back into bits, digit by digit.

| hex | bits   | hex | bits   | hex | bits   | hex | bits   |
| --- | ------ | --- | ------ | --- | ------ | --- | ------ |
| `0` | `0000` | `4` | `0100` | `8` | `1000` | `c` | `1100` |
| `1` | `0001` | `5` | `0101` | `9` | `1001` | `d` | `1101` |
| `2` | `0010` | `6` | `0110` | `a` | `1010` | `e` | `1110` |
| `3` | `0011` | `7` | `0111` | `b` | `1011` | `f` | `1111` |

`0x51#7` is the digits `5` and `1`, so `0101` and `0001`.
The width is seven, so drop the first of those eight bits: `1010001`.
~~~~

A literal needs both parts to be written out in the code.
When the number or the width comes from somewhere else, use `BitVec.ofNat`, which takes the width first and then the number.
`toNat` goes the other way, and gives the number that the bits stand for.

```lean
#eval BitVec.ofNat 4 5  -- 0x5#4
#eval BitVec.ofNat 4 21 -- 0x5#4
#eval (0b101#3).toNat   -- 5
```

Why do `5` and `21` give the same result?
In binary, `21` is `10101`, which takes five bits.
Only four fit in a `BitVec 4`, so the highest bit is dropped, and what is left, `0101`, is `5`.
A number that does not fit always loses its high bits.

## Arithmetic

The arithmetic operators work on two bit vectors of the same width.
The result has that width too, so it wraps around, as on the fixed-width integers.

```lean
#eval 5#4 + 3#4  -- 0x8#4
#eval 15#4 + 1#4 -- 0x0#4
#eval 0#4 - 1#4  -- 0xf#4
```

Four bits can count from `0` to `15`.
One more than `15` starts again at `0`, and one less than `0` is `15`, which `#eval` shows as `f`.

Two bit vectors of different widths do not mix.
`5#4 + 3#8` is rejected, in the same way that adding a `UInt8` to a `UInt16` is.

## Single bits

The bits of a bit vector are numbered from the right, starting at `0`.
Bit `0` is the **lowest bit**, the one that counts for `1`.

Here are the positions of `0b00110#5`:

| position | 4   | 3   | 2   | 1   | 0   |
| -------- | --- | --- | --- | --- | --- |
| bit      | `0` | `0` | `1` | `1` | `0` |

`getLsbD` reads the bit at a position as a `Bool`: `true` for `1`, and `false` for `0`.
For a position outside the vector, it gives `false`.

```lean
def flags : BitVec 5 := 0b00110#5

#eval flags.getLsbD 1 -- true
#eval flags.getLsbD 0 -- false
#eval flags.getLsbD 9 -- false
```

## Bitwise operators

The bitwise operators are those of the fixed-width integers, and they work on two bit vectors of the same width.

```lean
#eval 0b0110#4 &&& 0b0011#4 -- 0x2#4
#eval 0b0110#4 ||| 0b0011#4 -- 0x7#4
#eval 0b0110#4 ^^^ 0b0011#4 -- 0x5#4
```

Here the width starts to pay off.
`~~~` flips exactly as many bits as the vector has, and a shift drops the bits that leave the vector, so no stray bit can turn up beyond the width.

```lean
#eval ~~~ 0b0110#4   -- 0x9#4
#eval 0b0110#4 <<< 2 -- 0x8#4
#eval 0b0110#4 >>> 1 -- 0x3#4
```

In bits: `0110` flipped is `1001`.
Shifted two places to the left, `0110` becomes `1000`: one `1` has left the vector, and zeros came in on the right.

Sometimes the bits should not get lost.
`rotateLeft` and `rotateRight` shift too, but a bit that leaves on one side comes back in on the other, as if the bits sat in a circle.

```lean
#eval (0b1001#4).rotateLeft 1  -- 0x3#4
#eval (0b1001#4).rotateRight 1 -- 0xc#4
```

| operation       | bits   |
| --------------- | ------ |
| start           | `1001` |
| `rotateLeft 1`  | `0011` |
| `rotateRight 1` | `1100` |

## Other widths

Bit vectors of different widths cannot be added, but they can be joined.
`++` puts two bit vectors in one row, and the widths add up.
The left vector becomes the high bits of the result.

```lean
def joined : BitVec 7 := 0b101#3 ++ 0b0001#4

#eval joined -- 0x51#7
```

Three bits and four bits give seven bits: `101` and `0001` make `1010001`.
The type `BitVec 7` is checked: with `BitVec 8` there, the definition would be rejected.

`extractLsb'` goes the other way and cuts a piece out.
It takes the position of the lowest bit of the piece, and then the number of bits.

```lean
#eval joined.extractLsb' 0 4 -- 0x1#4
#eval joined.extractLsb' 4 3 -- 0x5#3
```

The first line takes four bits from position `0`, which gives `0001` back.
The second takes three bits from position `4`, which gives `101` back.

## Any width

A function does not have to pick one width.
With the width as an implicit parameter, it works for all of them, and Lean fills in the width from the argument.

```lean
def isFull {w : Nat} (bits : BitVec w) : Bool :=
  bits == BitVec.allOnes w

#eval isFull 0b111#3  -- true
#eval isFull 0b0111#4 -- false
```

`BitVec.allOnes w` is the vector of width `w` with every bit set.
Inside the function, `w` is a number like any other, so it can be used in the body.

## Index notation

The index notation `bits[i]` reads a bit as well.
It has no answer ready for a position outside the vector, so it takes only a position that is known to be less than the width.
A literal such as `2` can be checked on the spot, and a `Fin 5` is below `5` by its type.

```lean
#eval flags[2] -- true

def bitAt (bits : BitVec 5) (position : Fin 5) : Bool :=
  bits[position]

#eval bitAt flags 4 -- false
```

## Changing the width

`setWidth` changes the width and keeps the value as far as the new width allows.
A larger width adds zeros on the left, and a smaller one drops the high bits.

```lean
#eval (0b101#3).setWidth 8 -- 0x05#8
#eval (0xAB#8).setWidth 4  -- 0xb#4
```

`setWidth` fills with zeros.
`signExtend` fills with copies of the highest bit, which keeps the value of a signed number.

```lean
#eval (0b1001#4).setWidth 8   -- 0x09#8
#eval (0b1001#4).signExtend 8 -- 0xf9#8
```

## Signed or unsigned

A bit vector is only bits.
Whether `1111` means `15` or `-1` is a matter of how you read it, and both readings are available.

```lean
#eval (0b1111#4).toNat -- 15
#eval (0b1111#4).toInt -- -1
#eval (0b1111#4).msb   -- true
```

`toInt` reads the bits in two's complement, where the highest bit counts as negative, and `msb` is that highest bit, the "most significant bit".

Addition, subtraction and multiplication give the same bits under both readings, which is why there is only one `+`.
Comparisons and right shifts do not, so they come in two versions.

| unsigned  | signed            | on `0b1001#4` and `0b0001#4`                                    |
| --------- | ----------------- | --------------------------------------------------------------- |
| `a < b`   | `a.slt b`         | `false` (`9 < 1`), and `true` (`-7 < 1`)                        |
| `a >>> 1` | `a.sshiftRight 1` | `0x4#4` (a zero comes in), and `0xc#4` (the sign bit is copied) |

## Proofs about every bit vector

A `BitVec w` has only `2 ^ w` values, so a statement about all of them can be checked by trying each one.
For a small width, `decide` does exactly that.

```lean
example : ∀ a : BitVec 3, a ^^^ a = 0#3 := by decide
example : ∀ a b : BitVec 2, a &&& b = b &&& a := by decide
```

This is one of the reasons why Lean has bit vectors at all: programs that work on machine words can be proved correct, bit by bit.

## Fixed-width integers

The fixed-width integers are built on bit vectors: a `UInt8` is a `BitVec 8` in a wrapper, with a few extra functions around it.
`toBitVec` takes the wrapper off, and `ofBitVec` puts it back on.

```lean
#eval (200 : UInt8).toBitVec  -- 0xc8#8
#eval UInt8.ofBitVec 0b1100#8 -- 12
```

So everything that this concept says about `BitVec 8` is true of the bits of a `UInt8`, and the wrapping arithmetic of the fixed-width integers is the arithmetic of bit vectors.
