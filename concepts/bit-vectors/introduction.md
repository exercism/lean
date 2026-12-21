# Introduction

A `UInt8` has eight bits and a `UInt32` has thirty-two, and no other sizes are on offer.
A bit vector has as many bits as you ask for: `BitVec w` is the type of the sequences of `w` bits, for any `w`.
The width is a part of the type, as the length is a part of the type of a `Vector`.

## Literals

A bit vector literal is a number, then `#`, then the width.
`#eval` shows a bit vector in hexadecimal.

```lean
#eval 5#8         -- 0x05#8
#eval 0b0000101#7 -- 0x05#7
#eval 0xFF#12     -- 0x0ff#12
```

`BitVec.ofNat` takes the width first, and then the number: it is the tool when either is not a literal.
A number that does not fit loses its high bits.
`toNat` gives the number back.

```lean
#eval BitVec.ofNat 4 5   -- 0x5#4
#eval BitVec.ofNat 4 21  -- 0x5#4
#eval (0b101#3).toNat    -- 5
```

## Arithmetic

The arithmetic operators work on two bit vectors of the same width, and wrap around as on fixed-width integers.
Two bit vectors of different widths do not mix: that is a type error.

```lean
#eval 5#4 + 3#4  -- 0x8#4
#eval 15#4 + 1#4 -- 0x0#4
#eval 0#4 - 1#4  -- 0xf#4
```

## Single bits

Bit `0` is the lowest bit.
`getLsbD` reads the bit at a position as a `Bool`, and gives `false` for a position outside the vector.
The index notation works too, with a position that is known to be less than the width, such as a `Fin`.

```lean
def flags : BitVec 5 := 0b00110#5

#eval flags.getLsbD 1 -- true
#eval flags.getLsbD 0 -- false
#eval flags.getLsbD 9 -- false
#eval flags[2]        -- true

def bitAt (bits : BitVec 5) (position : Fin 5) : Bool :=
  bits[position]

#eval bitAt flags 4 -- false
```

## Bitwise operators

The bitwise operators are those of the fixed-width integers.
`~~~` flips exactly as many bits as the vector has, and a shift drops the bits that leave the vector.

```lean
#eval 0b0110#4 &&& 0b0011#4 -- 0x2#4
#eval 0b0110#4 ||| 0b0011#4 -- 0x7#4
#eval 0b0110#4 ^^^ 0b0011#4 -- 0x5#4
#eval ~~~ 0b0110#4          -- 0x9#4
#eval 0b0110#4 <<< 2        -- 0x8#4
#eval 0b0110#4 >>> 1        -- 0x3#4
```

`rotateLeft` and `rotateRight` shift too, but the bits that leave on one side come back on the other.

```lean
#eval (0b1001#4).rotateLeft 1  -- 0x3#4
#eval (0b1001#4).rotateRight 1 -- 0xc#4
```

## Other widths

`++` joins two bit vectors, and the widths add up: the left vector becomes the high bits.
`extractLsb'` goes the other way: it takes a start position and a number of bits.

```lean
def joined : BitVec 7 := 0b101#3 ++ 0b0001#4

#eval joined                 -- 0x51#7
#eval joined.extractLsb' 0 4 -- 0x1#4
#eval joined.extractLsb' 4 3 -- 0x5#3
```

`setWidth` keeps the value as far as the new width allows: it drops high bits, or adds zeros.

```lean
#eval (0b101#3).setWidth 8 -- 0x05#8
#eval (0xAB#8).setWidth 4  -- 0xb#4
```

## Any width

A function can work for every width, with the width as an implicit parameter.

```lean
def isFull {w : Nat} (bits : BitVec w) : Bool :=
  bits == BitVec.allOnes w

#eval isFull 0b111#3  -- true
#eval isFull 0b0111#4 -- false
```

## Fixed-width integers

A fixed-width integer is a bit vector with a few extra functions around it, and `toBitVec` and `ofBitVec` go from one to the other.

```lean
#eval (200 : UInt8).toBitVec    -- 0xc8#8
#eval UInt8.ofBitVec 0b1100#8   -- 12
```
