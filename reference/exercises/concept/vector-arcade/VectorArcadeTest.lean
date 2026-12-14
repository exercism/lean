import LeanTest
import VectorArcade

open LeanTest

def vectorArcadeTests : TestSuite :=
  (TestSuite.empty "VectorArcade")
  |>.addTest "adding two vectors" (do
      return assertEqual (({ x := 4, y := 1 } : VectorArcade.Vec2)) (({ x := 1, y := 2 } : VectorArcade.Vec2) + { x := 3, y := -1 })) (taskId := some 1)
  |>.addTest "adding negative coordinates" (do
      return assertEqual (({ x := -6, y := 5 } : VectorArcade.Vec2)) (({ x := -5, y := -2 } : VectorArcade.Vec2) + { x := -1, y := 7 })) (taskId := some 1)
  |>.addTest "subtracting two vectors" (do
      return assertEqual (({ x := -2, y := 3 } : VectorArcade.Vec2)) (({ x := 1, y := 2 } : VectorArcade.Vec2) - { x := 3, y := -1 })) (taskId := some 1)
  |>.addTest "subtracting a vector from itself" (do
      return assertEqual (({ x := 0, y := 0 } : VectorArcade.Vec2)) (({ x := 4, y := 9 } : VectorArcade.Vec2) - { x := 4, y := 9 })) (taskId := some 1)
  |>.addTest "flipping a vector" (do
      return assertEqual (({ x := -4, y := 2 } : VectorArcade.Vec2)) (-({ x := 4, y := -2 } : VectorArcade.Vec2))) (taskId := some 2)
  |>.addTest "flipping the zero vector" (do
      return assertEqual (({ x := 0, y := 0 } : VectorArcade.Vec2)) (-({ x := 0, y := 0 } : VectorArcade.Vec2))) (taskId := some 2)
  |>.addTest "scaling by three" (do
      return assertEqual (({ x := 6, y := -3 } : VectorArcade.Vec2)) (3 * ({ x := 2, y := -1 } : VectorArcade.Vec2))) (taskId := some 3)
  |>.addTest "scaling by zero" (do
      return assertEqual (({ x := 0, y := 0 } : VectorArcade.Vec2)) (0 * ({ x := 2, y := -1 } : VectorArcade.Vec2))) (taskId := some 3)
  |>.addTest "scaling by one" (do
      return assertEqual (({ x := -8, y := 3 } : VectorArcade.Vec2)) (1 * ({ x := -8, y := 3 } : VectorArcade.Vec2))) (taskId := some 3)
  |>.addTest "the zero vector" (do
      return assertEqual (({ x := 0, y := 0 } : VectorArcade.Vec2)) ((0 : VectorArcade.Vec2))) (taskId := some 4)
  |>.addTest "adding zero" (do
      return assertEqual (({ x := 5, y := 7 } : VectorArcade.Vec2)) (({ x := 5, y := 7 } : VectorArcade.Vec2) + 0)) (taskId := some 4)
  |>.addTest "three steps" (do
      return assertEqual (([{ x := 0, y := 0 }, { x := 1, y := 2 }, { x := 2, y := 4 }, { x := 3, y := 6 }] : List VectorArcade.Vec2)) (VectorArcade.trajectory ({ x := 0, y := 0 } : VectorArcade.Vec2) ({ x := 1, y := 2 } : VectorArcade.Vec2) 3)) (taskId := some 5)
  |>.addTest "no steps" (do
      return assertEqual (([{ x := 5, y := 5 }] : List VectorArcade.Vec2)) (VectorArcade.trajectory ({ x := 5, y := 5 } : VectorArcade.Vec2) ({ x := -1, y := 0 } : VectorArcade.Vec2) 0)) (taskId := some 5)
  |>.addTest "moving left and down" (do
      return assertEqual (([{ x := 10, y := 2 }, { x := 6, y := -1 }, { x := 2, y := -4 }] : List VectorArcade.Vec2)) (VectorArcade.trajectory ({ x := 10, y := 2 } : VectorArcade.Vec2) ({ x := -4, y := -3 } : VectorArcade.Vec2) 2)) (taskId := some 5)
  |>.addTest "two positions" (do
      return assertEqual 7 (VectorArcade.distance ({ x := 1, y := 2 } : VectorArcade.Vec2) ({ x := 4, y := -2 } : VectorArcade.Vec2))) (taskId := some 6)
  |>.addTest "the same position" (do
      return assertEqual 0 (VectorArcade.distance ({ x := 3, y := 3 } : VectorArcade.Vec2) ({ x := 3, y := 3 } : VectorArcade.Vec2))) (taskId := some 6)
  |>.addTest "the order does not matter" (do
      return assertEqual 7 (VectorArcade.distance ({ x := 4, y := -2 } : VectorArcade.Vec2) ({ x := 1, y := 2 } : VectorArcade.Vec2))) (taskId := some 6)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [vectorArcadeTests]
