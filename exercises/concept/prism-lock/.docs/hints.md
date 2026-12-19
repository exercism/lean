# Hints

## General

- [Fixed-Precision Integers][bitwise] in the Lean reference lists the bitwise operators of each type.
- [Bitwise Classes][fpil] in *Functional Programming in Lean* names the class behind each operator.

## 1. Pack a color

- Shifting a `UInt8` to the left pushes its bits out of the eight that it has: the value needs a wider type before it is shifted.

## 2. Read the channels

- Converting a `UInt32` to a `UInt8` keeps the lowest eight bits and drops the rest.

## 3. Invert a color

- `~~~` flips all 32 bits, also the highest eight, which have to stay `0`.

## 4. Blend two colors

- The sum of two channels may need nine bits, so adding two packed colors lets one channel spill into the next.

[bitwise]: https://lean-lang.org/doc/reference/latest/Basic-Types/Fixed-Precision-Integers/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Standard-Classes/#bitwise-classes
