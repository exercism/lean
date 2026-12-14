# Instructions

You are writing the colour palette of a pixel-art drawing app.
Each colour has three channels, red, green and blue, from `0` to `255`.
To save memory, the app packs a colour into a single `UInt32`: red in bits 16 to 23, green in bits 8 to 15, and blue in bits 0 to 7.
The highest 8 bits are always `0`.

Written in hexadecimal, a packed colour reads `0x00RRGGBB`.
For example, orange, with red `255`, green `136` and blue `0`, is `0xFF8800`.

## 1. Pack a colour

Define `pack`, a function with three parameters, the red, green and blue channels, each a `UInt8`.
It returns the packed colour.

```lean
#eval pack 255 136 0 == 0xFF8800 -- true
#eval pack 0 0 255               -- 255
```

## 2. Read the channels

Define `red`, `green` and `blue`, three functions that take a packed colour.
Each returns the value of its channel, as a `UInt8`.

```lean
#eval red 0xFF8800   -- 255
#eval green 0xFF8800 -- 136
#eval blue 0xFF8800  -- 0
```

## 3. Invert a colour

Define `invert`, a function that takes a packed colour.
It returns the colour with every channel inverted: each channel value `v` becomes `255 - v`.
The highest 8 bits stay `0`.

```lean
#eval invert 0xFF8800 == 0x0077FF -- true
#eval invert 0xFFFFFF             -- 0
```

## 4. Blend two colours

Define `blend`, a function with two parameters, two packed colours.
It returns the colour whose channels are the averages of the channels of the two colours, rounded down.

```lean
#eval blend 0xFF0000 0x0000FF == 0x7F007F -- true
#eval blend 0x000000 0x000002             -- 1
```
