import LeanTest
import EndlessScroll

open LeanTest

def endlessScrollTests : TestSuite :=
  (TestSuite.empty "EndlessScroll")
  |>.addTest "a scroll that shows a number" (do
      return assertEqual (7) (EndlessScroll.showing (EndlessScroll.Scroll.ofList [7, 9, 4]) (Thunk.mk fun _ => 60))) (taskId := some 1)
  |>.addTest "a scroll with a single line" (do
      return assertEqual (15) (EndlessScroll.showing (EndlessScroll.Scroll.ofList [15]) (Thunk.mk fun _ => 60))) (taskId := some 1)
  |>.addTest "a zero that shows is a number too" (do
      return assertEqual (0) (EndlessScroll.showing (EndlessScroll.Scroll.ofList [0, 3]) (Thunk.mk fun _ => 60))) (taskId := some 1)
  |>.addTest "a blank scroll gets Sefa's number" (do
      return assertEqual (60) (EndlessScroll.showing EndlessScroll.Scroll.blank (Thunk.mk fun _ => 60))) (taskId := some 1)
  |>.addTest "a scroll made from no numbers is blank" (do
      return assertEqual (12) (EndlessScroll.showing (EndlessScroll.Scroll.ofList []) (Thunk.mk fun _ => 12))) (taskId := some 1)
  |>.addTest "a thunk whose value is known already" (do
      return assertEqual (5) (EndlessScroll.showing EndlessScroll.Scroll.blank (Thunk.pure 5))) (taskId := some 1)
  |>.addTest "no turn at all" (do
      return assertEqual (some 7) (EndlessScroll.lineAfter 0 (EndlessScroll.Scroll.ofList [7, 9, 4]))) (taskId := some 2)
  |>.addTest "one turn" (do
      return assertEqual (some 9) (EndlessScroll.lineAfter 1 (EndlessScroll.Scroll.ofList [7, 9, 4]))) (taskId := some 2)
  |>.addTest "the last line" (do
      return assertEqual (some 4) (EndlessScroll.lineAfter 2 (EndlessScroll.Scroll.ofList [7, 9, 4]))) (taskId := some 2)
  |>.addTest "one turn too many" (do
      return assertEqual (none : Option Nat) (EndlessScroll.lineAfter 3 (EndlessScroll.Scroll.ofList [7, 9, 4]))) (taskId := some 2)
  |>.addTest "many turns too many" (do
      return assertEqual (none : Option Nat) (EndlessScroll.lineAfter 50 (EndlessScroll.Scroll.ofList [7, 9, 4]))) (taskId := some 2)
  |>.addTest "a blank scroll shows nothing" (do
      return assertEqual (none : Option Nat) (EndlessScroll.lineAfter 0 EndlessScroll.Scroll.blank)) (taskId := some 2)
  |>.addTest "a longer scroll" (do
      return assertEqual (some 17) (EndlessScroll.lineAfter 6 (EndlessScroll.Scroll.ofList [2, 3, 5, 7, 11, 13, 17, 19]))) (taskId := some 2)
  |>.addTest "three pegs, more than twice round" (do
      return assertEqual ([3, 1, 2, 3, 1, 2, 3]) ((EndlessScroll.pegged [3, 1, 2]).first 7)) (taskId := some 3)
  |>.addTest "a single peg" (do
      return assertEqual ([5, 5, 5, 5]) ((EndlessScroll.pegged [5]).first 4)) (taskId := some 3)
  |>.addTest "less than once round" (do
      return assertEqual ([4, 8]) ((EndlessScroll.pegged [4, 8, 15, 16]).first 2)) (taskId := some 3)
  |>.addTest "a wheel without pegs" (do
      return assertEqual ([] : List Nat) ((EndlessScroll.pegged []).first 4)) (taskId := some 3)
  |>.addTest "nothing is asked of an endless scroll" (do
      return assertEqual ([] : List Nat) ((EndlessScroll.pegged [3, 1, 2]).first 0)) (taskId := some 3)
  |>.addTest "the first line shows at once" (do
      return assertEqual (8) (EndlessScroll.showing (EndlessScroll.pegged [8, 2]) (Thunk.mk fun _ => 0))) (taskId := some 3)
  |>.addTest "a thousand turns" (do
      return assertEqual (some 1) (EndlessScroll.lineAfter 1000 (EndlessScroll.pegged [3, 1, 2]))) (taskId := some 3)
  |>.addTest "pegs with the same number" (do
      return assertEqual ([6, 6, 1, 6, 6]) ((EndlessScroll.pegged [6, 6, 1]).first 5)) (taskId := some 3)
  |>.addTest "two scrolls of the same length" (do
      return assertEqual ([11, 22, 33]) ((EndlessScroll.summed (EndlessScroll.Scroll.ofList [1, 2, 3]) (EndlessScroll.Scroll.ofList [10, 20, 30])).first 5)) (taskId := some 4)
  |>.addTest "the second runs out first" (do
      return assertEqual ([11, 22]) ((EndlessScroll.summed (EndlessScroll.Scroll.ofList [1, 2, 3]) (EndlessScroll.Scroll.ofList [10, 20])).first 5)) (taskId := some 4)
  |>.addTest "the first runs out first" (do
      return assertEqual ([14]) ((EndlessScroll.summed (EndlessScroll.Scroll.ofList [4]) (EndlessScroll.Scroll.ofList [10, 20, 30])).first 5)) (taskId := some 4)
  |>.addTest "a blank first scroll" (do
      return assertEqual ([] : List Nat) ((EndlessScroll.summed EndlessScroll.Scroll.blank (EndlessScroll.Scroll.ofList [10, 20])).first 5)) (taskId := some 4)
  |>.addTest "a blank second scroll" (do
      return assertEqual ([] : List Nat) ((EndlessScroll.summed (EndlessScroll.Scroll.ofList [1, 2]) EndlessScroll.Scroll.blank).first 5)) (taskId := some 4)
  |>.addTest "two endless scrolls" (do
      return assertEqual ([11, 22, 31, 12]) ((EndlessScroll.summed (EndlessScroll.pegged [1, 2]) (EndlessScroll.pegged [10, 20, 30])).first 4)) (taskId := some 4)
  |>.addTest "an endless scroll and one that runs out" (do
      return assertEqual ([6, 7, 6]) ((EndlessScroll.summed (EndlessScroll.pegged [1, 2]) (EndlessScroll.Scroll.ofList [5, 5, 5])).first 9)) (taskId := some 4)
  |>.addTest "one that runs out and an endless scroll" (do
      return assertEqual ([12, 12, 12]) ((EndlessScroll.summed (EndlessScroll.Scroll.ofList [5, 5, 5]) (EndlessScroll.pegged [7])).first 9)) (taskId := some 4)
  |>.addTest "far along two endless scrolls" (do
      return assertEqual (some 31) (EndlessScroll.lineAfter 500 (EndlessScroll.summed (EndlessScroll.pegged [1, 2]) (EndlessScroll.pegged [10, 20, 30])))) (taskId := some 4)
  |>.addTest "three drums" (do
      return assertEqual ([101, 211, 301, 111]) ((EndlessScroll.summed (EndlessScroll.pegged [1]) (EndlessScroll.summed (EndlessScroll.pegged [0, 10]) (EndlessScroll.pegged [100, 200, 300]))).first 4)) (taskId := some 4)
  |>.addTest "the second line is large enough" (do
      return assertEqual (some 1) (EndlessScroll.cranksUntil 25 (EndlessScroll.Scroll.ofList [7, 30, 4]))) (taskId := some 5)
  |>.addTest "the line that shows is large enough" (do
      return assertEqual (some 0) (EndlessScroll.cranksUntil 5 (EndlessScroll.Scroll.ofList [7, 30, 4]))) (taskId := some 5)
  |>.addTest "the scroll runs out" (do
      return assertEqual (none : Option Nat) (EndlessScroll.cranksUntil 99 (EndlessScroll.Scroll.ofList [7, 30]))) (taskId := some 5)
  |>.addTest "a number equal to the limit is not enough" (do
      return assertEqual (none : Option Nat) (EndlessScroll.cranksUntil 30 (EndlessScroll.Scroll.ofList [7, 30, 4]))) (taskId := some 5)
  |>.addTest "the last line is the first large one" (do
      return assertEqual (some 2) (EndlessScroll.cranksUntil 30 (EndlessScroll.Scroll.ofList [7, 30, 31]))) (taskId := some 5)
  |>.addTest "a blank scroll" (do
      return assertEqual (none : Option Nat) (EndlessScroll.cranksUntil 0 EndlessScroll.Scroll.blank)) (taskId := some 5)
  |>.addTest "an endless scroll" (do
      return assertEqual (some 2) (EndlessScroll.cranksUntil 2 (EndlessScroll.pegged [1, 2, 3]))) (taskId := some 5)
  |>.addTest "two coupled drums" (do
      return assertEqual (some 5) (EndlessScroll.cranksUntil 31 (EndlessScroll.summed (EndlessScroll.pegged [1, 2]) (EndlessScroll.pegged [10, 20, 30])))) (taskId := some 5)
  |>.addTest "only the first large number counts" (do
      return assertEqual (some 1) (EndlessScroll.cranksUntil 8 (EndlessScroll.Scroll.ofList [1, 9, 2, 40]))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [endlessScrollTests]
