# Hints

## General

- The [Fixed-Precision Integers][fixed] section of the Lean reference describes these types and their conversions.

## 1. Increment a register

- `UInt8` arithmetic already wraps around.

## 2. Add with a carry

- The wrapped sum is smaller than either number exactly when the true sum was too large.
- You can also compare with the sum of the two values as `Nat`.

## 3. Read a signed value

- `toInt8` reads the same bits as a signed number, and `toInt` converts that to an `Int`.

## 4. Build an address

- Convert both bytes to `UInt16` before the multiplication, or it will wrap at `255`.

## 5. Run a timer

- Convert the number of frames to a `UInt8` first: the conversion wraps around, just like the timer.

[fixed]: https://lean-lang.org/doc/reference/latest/Basic-Types/Fixed-Precision-Integers/
