import LeanTest
import BuildersNumerals

open LeanTest

def buildersNumeralsTests : TestSuite :=
  (TestSuite.empty "BuildersNumerals")
  |>.addTest "a glyph" (do
      return assertEqual (({ coils := 1, heels := 2, strokes := 3 } : BuildersNumerals.Glyph)) (⟪1, 2, 3⟫)) (taskId := some 1)
  |>.addTest "only strokes" (do
      return assertEqual (({ coils := 0, heels := 0, strokes := 7 } : BuildersNumerals.Glyph)) (⟪0, 0, 7⟫)) (taskId := some 1)
  |>.addTest "merging two glyphs" (do
      return assertEqual (({ coils := 1, heels := 11, strokes := 12 } : BuildersNumerals.Glyph)) (BuildersNumerals.merge (({ coils := 1, heels := 2, strokes := 3 } : BuildersNumerals.Glyph)) (({ coils := 0, heels := 9, strokes := 9 } : BuildersNumerals.Glyph)))) (taskId := some 2)
  |>.addTest "the operator" (do
      return assertEqual (({ coils := 1, heels := 11, strokes := 12 } : BuildersNumerals.Glyph)) (⟪1, 2, 3⟫ ⊞ ⟪0, 9, 9⟫)) (taskId := some 2)
  |>.addTest "chaining the operator" (do
      return assertEqual (({ coils := 1, heels := 1, strokes := 1 } : BuildersNumerals.Glyph)) (⟪1, 0, 0⟫ ⊞ ⟪0, 1, 0⟫ ⊞ ⟪0, 0, 1⟫)) (taskId := some 2)
  |>.addTest "three times" (do
      return assertEqual (({ coils := 0, heels := 3, strokes := 6 } : BuildersNumerals.Glyph)) (BuildersNumerals.times 3 (({ coils := 0, heels := 1, strokes := 2 } : BuildersNumerals.Glyph)))) (taskId := some 3)
  |>.addTest "the scaling operator" (do
      return assertEqual (({ coils := 0, heels := 3, strokes := 6 } : BuildersNumerals.Glyph)) (3 ⊠ ⟪0, 1, 2⟫)) (taskId := some 3)
  |>.addTest "the operator binds more tightly than ⊞" (do
      return assertEqual (({ coils := 2, heels := 4, strokes := 7 } : BuildersNumerals.Glyph)) (⟪0, 0, 1⟫ ⊞ 2 ⊠ ⟪1, 2, 3⟫)) (taskId := some 3)
  |>.addTest "the operator groups to the right" (do
      return assertEqual (({ coils := 0, heels := 6, strokes := 12 } : BuildersNumerals.Glyph)) (2 ⊠ 3 ⊠ ⟪0, 1, 2⟫)) (taskId := some 3)
  |>.addTest "zero times" (do
      return assertEqual (({ coils := 0, heels := 0, strokes := 0 } : BuildersNumerals.Glyph)) (0 ⊠ ⟪4, 5, 6⟫)) (taskId := some 3)
  |>.addTest "a tidy glyph" (do
      return assertEqual (({ coils := 0, heels := 0, strokes := 7 } : BuildersNumerals.Glyph)) (BuildersNumerals.normalize (({ coils := 0, heels := 0, strokes := 7 } : BuildersNumerals.Glyph)))) (taskId := some 4)
  |>.addTest "carrying strokes and heels" (do
      return assertEqual (({ coils := 2, heels := 2, strokes := 2 } : BuildersNumerals.Glyph)) (♮⟪1, 11, 12⟫)) (taskId := some 4)
  |>.addTest "many strokes" (do
      return assertEqual (({ coils := 3, heels := 4, strokes := 5 } : BuildersNumerals.Glyph)) (♮⟪0, 0, 345⟫)) (taskId := some 4)
  |>.addTest "the prefix operator binds more tightly than ⊠" (do
      return assertEqual (({ coils := 0, heels := 2, strokes := 10 } : BuildersNumerals.Glyph)) (2 ⊠ ♮⟪0, 0, 15⟫)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [buildersNumeralsTests]
