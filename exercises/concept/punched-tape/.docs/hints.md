# Hints

## General

- [Byte Arrays][bytes] in the Lean reference lists the functions of `ByteArray`.
- The number of bytes of a text and the number of its characters are not the same thing.

## 1. Sum the rows

- `UInt8` addition wraps around by itself, but only as long as the sum is a `UInt8` too.

## 2. Read a number

- A `UInt8` that is shifted left by `8` is `0`: the byte has to be widened before the shift.

## 3. Punch a strip

- A conversion to `UInt8` keeps the low eight bits, and drops the rest.
- The checksum covers the bytes of the text, and not the two rows of the number.

## 4. Read a strip

- `extract` does not complain when the tape is too short: it returns the bytes that are there.

## 5. Read a tape

- Lean does not check that a `while` loop ends, so the position has to move on in every round.

[bytes]: https://lean-lang.org/doc/reference/latest/Basic-Types/Byte-Arrays/
