# Hints

## General

- The [Bitwise operators][bitwise] are described with each integer type in the Lean reference.

## 1. Pack a colour

- Convert each channel to a `UInt32` before shifting it: shifting a `UInt8` by 8 or more does not move its bits out of the byte.
- `<<<` moves a channel to its place, and `|||` combines the channels.

## 2. Read the channels

- Shift the channel down to the lowest 8 bits, and mask the rest away with `&&& 0xFF`.
- `toUInt8` converts the result.

## 3. Invert a colour

- `~~~` flips every bit, including the highest 8 bits, so mask them away.
- `^^^` with a mask of the 24 colour bits is another way.

## 4. Blend two colours

- Reuse `pack`, `red`, `green` and `blue`.
- Add the channels as `Nat` or `UInt32` values, so that the sum does not wrap around.

[bitwise]: https://lean-lang.org/doc/reference/latest/Basic-Types/Fixed-Precision-Integers/
