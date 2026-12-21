# Hints

## General

- [Bitvectors][bitvec] in the Lean reference lists the functions of `BitVec`.
- `#eval` shows a bit vector in hexadecimal, and a literal can be written in binary: `0b0000101#7` and `0x05#7` are the same value.

## 1. Light a lantern

- A shift takes its distance as a `Nat`, and a `Fin 7` is not one.

## 2. Count the lights

- The width is an implicit parameter of the function, and it can be used as a value in the body.

## 3. Turn the ring

- A turn by seven lanterns gives the same state as no turn at all, so only a few turns are worth trying.
- A shift loses the light that leaves the Star.

## 4. Split day and night

- The width of a result is a part of its type, so Lean rejects a pair whose parts do not have three and four bits.

## 5. Strike the hour

- The neighbors of every lantern are where its light would be after a turn of the ring by one lantern, forwards or backwards.

[bitvec]: https://lean-lang.org/doc/reference/latest/Basic-Types/Bitvectors/
