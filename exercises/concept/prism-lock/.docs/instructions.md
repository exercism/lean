# Instructions

The reckoner has a door of its own, and on it a lock of light: three prisms that glow red, green and blue, and that have to show the right color together.
Each prism is a channel of the color, from `0` to `255`.
The reckoner keeps a color in a single `UInt32`: red in bits 16 to 23, green in bits 8 to 15, and blue in bits 0 to 7.
The highest 8 bits are always `0`.

Written in hexadecimal, a packed color reads `0x00RRGGBB`.
For example, orange, with red `255`, green `136` and blue `0`, is `0xFF8800`.

## 1. Pack a color

Define `pack`, a function that takes the red, green and blue channels, each a `UInt8`.
It returns the packed color.

```lean
#eval pack 255 136 0 == 0xFF8800 -- true
#eval pack 0 0 255               -- 255
```

## 2. Read the channels

Define `red`, `green` and `blue`, three functions that take a packed color.
Each returns the value of its channel, as a `UInt8`.

```lean
#eval red 0xFF8800   -- 255
#eval green 0xFF8800 -- 136
#eval blue 0xFF8800  -- 0
```

## 3. Invert a color

Ilva's notes say that the lock answers every color with its opposite.

Define `invert`, a function that takes a packed color.
It returns the color with every channel inverted: each channel value `v` becomes `255 - v`.
The highest 8 bits stay `0`.

```lean
#eval invert 0xFF8800 == 0x0077FF -- true
#eval invert 0xFFFFFF             -- 0
```

## 4. Blend two colors

When two colors are set one after the other, the prisms settle halfway between them.

Define `blend`, a function that takes two packed colors.
It returns the color whose channels are the averages of the channels of the two colors, rounded down.

```lean
#eval blend 0xFF0000 0x0000FF == 0x7F007F -- true
#eval blend 0x000000 0x000002             -- 1
```
