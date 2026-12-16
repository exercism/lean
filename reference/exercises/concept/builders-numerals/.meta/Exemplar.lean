namespace BuildersNumerals

structure Glyph where
  coils : Nat
  heels : Nat
  strokes : Nat
  deriving Repr, BEq

notation "⟪" c ", " h ", " s "⟫" => Glyph.mk c h s

def merge (a b : Glyph) : Glyph :=
  ⟪a.coils + b.coils, a.heels + b.heels, a.strokes + b.strokes⟫

infixl:65 " ⊞ " => merge

def times (n : Nat) (g : Glyph) : Glyph :=
  ⟪n * g.coils, n * g.heels, n * g.strokes⟫

infixr:70 " ⊠ " => times

def normalize (g : Glyph) : Glyph :=
  let total := 100 * g.coils + 10 * g.heels + g.strokes
  ⟪total / 100, total / 10 % 10, total % 10⟫

prefix:100 "♮" => normalize

end BuildersNumerals
