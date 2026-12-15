import LeanTest
import HieroglyphMath

open LeanTest

def hieroglyphMathTests : TestSuite :=
  (TestSuite.empty "HieroglyphMath")
  |>.addTest "a glyph" (do
      return assertEqual (({ coils := 1, heels := 2, strokes := 3 } : HieroglyphMath.Glyph)) (⟪1, 2, 3⟫)) (taskId := some 1)
  |>.addTest "only strokes" (do
      return assertEqual (({ coils := 0, heels := 0, strokes := 7 } : HieroglyphMath.Glyph)) (⟪0, 0, 7⟫)) (taskId := some 1)
  |>.addTest "merging two glyphs" (do
      return assertEqual (({ coils := 1, heels := 11, strokes := 12 } : HieroglyphMath.Glyph)) (HieroglyphMath.merge (({ coils := 1, heels := 2, strokes := 3 } : HieroglyphMath.Glyph)) (({ coils := 0, heels := 9, strokes := 9 } : HieroglyphMath.Glyph)))) (taskId := some 2)
  |>.addTest "the operator" (do
      return assertEqual (({ coils := 1, heels := 11, strokes := 12 } : HieroglyphMath.Glyph)) (⟪1, 2, 3⟫ ⊞ ⟪0, 9, 9⟫)) (taskId := some 2)
  |>.addTest "chaining the operator" (do
      return assertEqual (({ coils := 1, heels := 1, strokes := 1 } : HieroglyphMath.Glyph)) (⟪1, 0, 0⟫ ⊞ ⟪0, 1, 0⟫ ⊞ ⟪0, 0, 1⟫)) (taskId := some 2)
  |>.addTest "three times" (do
      return assertEqual (({ coils := 0, heels := 3, strokes := 6 } : HieroglyphMath.Glyph)) (HieroglyphMath.times 3 (({ coils := 0, heels := 1, strokes := 2 } : HieroglyphMath.Glyph)))) (taskId := some 3)
  |>.addTest "the scaling operator" (do
      return assertEqual (({ coils := 0, heels := 3, strokes := 6 } : HieroglyphMath.Glyph)) (3 ⊠ ⟪0, 1, 2⟫)) (taskId := some 3)
  |>.addTest "the operator binds more tightly than ⊞" (do
      return assertEqual (({ coils := 2, heels := 4, strokes := 7 } : HieroglyphMath.Glyph)) (⟪0, 0, 1⟫ ⊞ 2 ⊠ ⟪1, 2, 3⟫)) (taskId := some 3)
  |>.addTest "the operator groups to the right" (do
      return assertEqual (({ coils := 0, heels := 6, strokes := 12 } : HieroglyphMath.Glyph)) (2 ⊠ 3 ⊠ ⟪0, 1, 2⟫)) (taskId := some 3)
  |>.addTest "zero times" (do
      return assertEqual (({ coils := 0, heels := 0, strokes := 0 } : HieroglyphMath.Glyph)) (0 ⊠ ⟪4, 5, 6⟫)) (taskId := some 3)
  |>.addTest "a tidy glyph" (do
      return assertEqual (({ coils := 0, heels := 0, strokes := 7 } : HieroglyphMath.Glyph)) (HieroglyphMath.normalize (({ coils := 0, heels := 0, strokes := 7 } : HieroglyphMath.Glyph)))) (taskId := some 4)
  |>.addTest "carrying strokes and heels" (do
      return assertEqual (({ coils := 2, heels := 2, strokes := 2 } : HieroglyphMath.Glyph)) (♮⟪1, 11, 12⟫)) (taskId := some 4)
  |>.addTest "many strokes" (do
      return assertEqual (({ coils := 3, heels := 4, strokes := 5 } : HieroglyphMath.Glyph)) (♮⟪0, 0, 345⟫)) (taskId := some 4)
  |>.addTest "the prefix operator binds more tightly than ⊠" (do
      return assertEqual (({ coils := 0, heels := 2, strokes := 10 } : HieroglyphMath.Glyph)) (2 ⊠ ♮⟪0, 0, 15⟫)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [hieroglyphMathTests]
