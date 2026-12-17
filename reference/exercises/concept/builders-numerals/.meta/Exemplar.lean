namespace BuildersNumerals

structure Glyph where
  coils : Nat
  heels : Nat
  strokes : Nat
  deriving Repr, BEq

notation "⟪" c ", " h ", " s "⟫" => Glyph.mk c h s

def merge (a b : Glyph) : Glyph :=
  ⟪a.coils + b.coils, a.heels + b.heels, a.strokes + b.strokes⟫

def times (n : Nat) (g : Glyph) : Glyph :=
  ⟪n * g.coils, n * g.heels, n * g.strokes⟫

def normalize (g : Glyph) : Glyph :=
  let total := 100 * g.coils + 10 * g.heels + g.strokes
  ⟪total / 100, total / 10 % 10, total % 10⟫

infixl:65 " ⊞ " => merge

infixr:70 " ⊠ " => times

prefix:100 "♮" => normalize

end BuildersNumerals
