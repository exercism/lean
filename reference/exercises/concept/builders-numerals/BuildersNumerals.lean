namespace BuildersNumerals

structure Glyph where
  coils : Nat
  heels : Nat
  strokes : Nat
  deriving Repr, BEq

-- Declare the `⟪c, h, s⟫` notation here.

/-- Returns the glyph with the symbols of both glyphs.
   Arguments:
   1. `a`: the first glyph
   2. `b`: the second glyph
-/
def merge (a b : Glyph) : Glyph :=
  sorry --remove this line and implement the function

-- Declare the `⊞` operator here.

/-- Returns the glyph with every count multiplied.
   Arguments:
   1. `n`: the number of times
   2. `g`: the glyph
-/
def times (n : Nat) (g : Glyph) : Glyph :=
  sorry --remove this line and implement the function

-- Declare the `⊠` operator here.

/-- Returns the glyph for the same number as `g`, with fewer than ten strokes and heels. -/
def normalize (g : Glyph) : Glyph :=
  sorry --remove this line and implement the function

-- Declare the `♮` operator here.

end BuildersNumerals
