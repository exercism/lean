# Instructions

On the far side of the bridge, at a desk covered in maps, sits Ilva Quill.
She was never taken: she came here to keep the Arbiter out of Captain Varro's hands, and left a trail that only someone who can prove things could follow.
You have a hundred questions, and she answers the first by teaching you to write numbers as the Builders did.
The Builders wrote a number with three kinds of symbols: a coil for each hundred, a heel for each ten, and a stroke for each one.
A glyph stores a number as the count of each symbol:

```lean
structure Glyph where
  coils : Nat
  heels : Nat
  strokes : Nat
  deriving Repr, BEq
```

For example, 123 is 1 coil, 2 heels and 3 strokes.

## 1. Write glyphs and their operators

Declare a notation `⟪c, h, s⟫` for the glyph with `c` coils, `h` heels and `s` strokes.

The exercise file holds three functions for the next tasks: `merge`, `times` and `normalize`.
Below them, declare an operator for each:

- the infix operator `⊞` for `merge`, with the same precedence as `+`, and grouping to the left,
- the infix operator `⊠` for `times`, with the same precedence as `*`, and grouping to the right,
- the prefix operator `♮` for `normalize`, with precedence `100`.

Grouping to the right lets you repeat a glyph several times over: `2 ⊠ 3 ⊠ g` means `2 ⊠ (3 ⊠ g)`.
Grouped to the left, it would mean `(2 ⊠ 3) ⊠ g`, and `2 ⊠ 3` does not make sense, because `3` is not a glyph.

```lean
#eval ⟪1, 2, 3⟫ -- { coils := 1, heels := 2, strokes := 3 }
#eval ⟪0, 0, 7⟫ -- { coils := 0, heels := 0, strokes := 7 }
```

## 2. Combine glyphs

The Builders added numbers by writing all their symbols together.

Define `merge`, a function that takes two glyphs.
It returns the glyph with the symbols of both: the coils added, the heels added and the strokes added.

```lean
#eval ⟪1, 2, 3⟫ ⊞ ⟪0, 9, 9⟫     -- { coils := 1, heels := 11, strokes := 12 }
#eval merge ⟪0, 0, 1⟫ ⟪0, 0, 1⟫ -- { coils := 0, heels := 0, strokes := 2 }
```

## 3. Repeat glyphs

Define `times`, a function with two parameters:

1. a number of times,
2. a glyph.

It returns the glyph with every count multiplied by the number.

```lean
#eval 3 ⊠ ⟪0, 1, 2⟫             -- { coils := 0, heels := 3, strokes := 6 }
#eval 2 ⊠ 3 ⊠ ⟪0, 1, 2⟫         -- { coils := 0, heels := 6, strokes := 12 }
#eval ⟪0, 0, 1⟫ ⊞ 2 ⊠ ⟪1, 2, 3⟫ -- { coils := 2, heels := 4, strokes := 7 }
```

## 4. Tidy up

The Builders never wrote ten of the same symbol: ten strokes became a heel, and ten heels became a coil.

Define `normalize`, a function that takes a glyph.
It returns the glyph for the same number, with fewer than ten strokes and fewer than ten heels.

```lean
#eval ♮⟪1, 11, 12⟫        -- { coils := 2, heels := 2, strokes := 2 }
#eval normalize ⟪0, 0, 7⟫ -- { coils := 0, heels := 0, strokes := 7 }
#eval 2 ⊠ ♮⟪0, 0, 15⟫     -- { coils := 0, heels := 2, strokes := 10 }
```
