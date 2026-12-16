# Hints

## General

- [Fixed-Precision Integers][fixed] in the Lean reference lists the fixed-width types and the conversions between them.
- Arithmetic on a `UInt8` never fails and never grows: a result outside `0` to `255` wraps around.

## 2. Add with a carry

- The true sum does not fit in a `UInt8`, so the carry cannot be read off a `UInt8` sum by comparing it with `255`.

## 3. Read a signed value

- A `UInt8` and an `Int8` can hold the same eight bits and read them differently.

## 4. Find a drawer

- A product of two `UInt8` values is still a `UInt8`, and has wrapped around before it is converted to anything wider.

## 5. Run the countdown

- Converting a `Nat` to a `UInt8` wraps around too, which is exactly what a dial does with a large number of ticks.

[fixed]: https://lean-lang.org/doc/reference/latest/Basic-Types/Fixed-Precision-Integers/
