import LeanTest
import BoneDice

open LeanTest

/-- Rolls `count` dice with eight faces, one after another, as the instructions describe. -/
def expectedRolls : Nat → StdGen → List Nat × StdGen
  | 0, gen => ([], gen)
  | count + 1, gen =>
    let (roll, gen) := randNat gen 1 8
    let (rolls, gen) := expectedRolls count gen
    (roll :: rolls, gen)

def boneDiceTests : TestSuite :=
  (TestSuite.empty "BoneDice")
  |>.addTest "the total for seed 42" (do
      return assertEqual 12 ((BoneDice.rollTotal (mkStdGen 42)).1)) (taskId := some 1)
  |>.addTest "the total for seed 7" (do
      return assertEqual 5 ((BoneDice.rollTotal (mkStdGen 7)).1)) (taskId := some 1)
  |>.addTest "the generator that is left after two rolls" (do
      return assertEqual 4 ((randNat (BoneDice.rollTotal (mkStdGen 42)).2 1 8).1)) (taskId := some 1)
  |>.addTest "the totals for fifty seeds" (do
      return assertEqual true ((List.range 50).all (fun k => (BoneDice.rollTotal (mkStdGen (1000 * k))).1 == (expectedRolls 2 (mkStdGen (1000 * k))).1.sum))) (taskId := some 1)
  |>.addTest "five dice for seed 42" (do
      return assertEqual [6, 6, 4, 1, 3] ((BoneDice.rollMany 5 (mkStdGen 42)).1)) (taskId := some 2)
  |>.addTest "four dice for seed 2024" (do
      return assertEqual [2, 5, 1, 5] ((BoneDice.rollMany 4 (mkStdGen 2024)).1)) (taskId := some 2)
  |>.addTest "no dice" (do
      return assertEqual ([] : List Nat) ((BoneDice.rollMany 0 (mkStdGen 42)).1)) (taskId := some 2)
  |>.addTest "the generator that is left after four rolls" (do
      return assertEqual 3 ((randNat (BoneDice.rollMany 4 (mkStdGen 42)).2 1 8).1)) (taskId := some 2)
  |>.addTest "the generator that is left after no rolls" (do
      return assertEqual 2 ((randNat (BoneDice.rollMany 0 (mkStdGen 2024)).2 1 8).1)) (taskId := some 2)
  |>.addTest "three hundred dice show every face" (do
      return assertEqual true ((List.range 8).all (fun face => (BoneDice.rollMany 300 (mkStdGen 9)).1.contains (face + 1)))) (taskId := some 2)
  |>.addTest "three hundred dice show nothing but faces" (do
      return assertEqual true ((BoneDice.rollMany 300 (mkStdGen 9)).1.all (fun roll => 1 <= roll && roll <= 8))) (taskId := some 2)
  |>.addTest "a lot for seed 2024" (do
      return assertEqual (some ("Brann", ["Tobin", "Sefa", "you"])) ((BoneDice.drawLot ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 2024)).1)) (taskId := some 3)
  |>.addTest "a lot for seed 31337" (do
      return assertEqual (some ("you", ["Tobin", "Brann", "Sefa"])) ((BoneDice.drawLot ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 31337)).1)) (taskId := some 3)
  |>.addTest "a lot for seed 99999" (do
      return assertEqual (some ("Tobin", ["Brann", "Sefa", "you"])) ((BoneDice.drawLot ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 99999)).1)) (taskId := some 3)
  |>.addTest "an empty cup" (do
      return assertEqual (none : Option (String × List String)) ((BoneDice.drawLot [] (mkStdGen 2024)).1)) (taskId := some 3)
  |>.addTest "an empty cup leaves the generator alone" (do
      return assertEqual 2 ((randNat (BoneDice.drawLot [] (mkStdGen 2024)).2 1 8).1)) (taskId := some 3)
  |>.addTest "a draw moves the generator on once" (do
      return assertEqual 5 ((randNat (BoneDice.drawLot ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 2024)).2 1 8).1)) (taskId := some 3)
  |>.addTest "the last lot in the cup" (do
      return assertEqual (some ("Sefa", ([] : List String))) ((BoneDice.drawLot ["Sefa"] (mkStdGen 5)).1)) (taskId := some 3)
  |>.addTest "every name comes up over two hundred seeds" (do
      return assertEqual true (["Tobin", "Brann", "Sefa", "you"].all (fun name => (List.range 200).any (fun k => ((BoneDice.drawLot ["Tobin", "Brann", "Sefa", "you"] (mkStdGen (1000 * k))).1.map (·.1)) == some name)))) (taskId := some 3)
  |>.addTest "the order for seed 2024" (do
      return assertEqual ["Brann", "you", "Tobin", "Sefa"] ((BoneDice.drawingOrder ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 2024)).1)) (taskId := some 4)
  |>.addTest "the order for seed 31337" (do
      return assertEqual ["you", "Sefa", "Brann", "Tobin"] ((BoneDice.drawingOrder ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 31337)).1)) (taskId := some 4)
  |>.addTest "the order for seed 42" (do
      return assertEqual ["Brann", "Tobin", "you", "Sefa"] ((BoneDice.drawingOrder ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 42)).1)) (taskId := some 4)
  |>.addTest "nothing to draw" (do
      return assertEqual ([] : List String) ((BoneDice.drawingOrder [] (mkStdGen 42)).1)) (taskId := some 4)
  |>.addTest "a single lot" (do
      return assertEqual ["Sefa"] ((BoneDice.drawingOrder ["Sefa"] (mkStdGen 2024)).1)) (taskId := some 4)
  |>.addTest "the generator that is left after four draws" (do
      return assertEqual 3 ((randNat (BoneDice.drawingOrder ["Tobin", "Brann", "Sefa", "you"] (mkStdGen 2024)).2 1 8).1)) (taskId := some 4)
  |>.addTest "every order comes up over three hundred seeds" (do
      return assertEqual 24 (((List.range 300).map (fun k => (BoneDice.drawingOrder ["Tobin", "Brann", "Sefa", "you"] (mkStdGen (997 * k))).1)).eraseDups.length)) (taskId := some 4)
  |>.addTest "five dice of game 42" (do
      return assertEqual [6, 6, 4, 1, 3] ((← BoneDice.replay 42 5))) (taskId := some 5)
  |>.addTest "three dice of game 7" (do
      return assertEqual [4, 1, 4] ((← BoneDice.replay 7 3))) (taskId := some 5)
  |>.addTest "a game without dice" (do
      return assertEqual ([] : List Nat) ((← BoneDice.replay 2024 0))) (taskId := some 5)
  |>.addTest "eight dice of game 31337" (do
      return assertEqual [8, 4, 8, 7, 4, 4, 5, 1] ((← BoneDice.replay 31337 8))) (taskId := some 5)
  |>.addTest "the same game twice in a row" (do
      return assertEqual true ((← BoneDice.replay 2024 6) == (← BoneDice.replay 2024 6))) (taskId := some 5)
  |>.addTest "a game after another game" (do
      return assertEqual [2, 5, 1, 5] ((← do let _ ← BoneDice.replay 99 20; BoneDice.replay 2024 4))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [boneDiceTests]
