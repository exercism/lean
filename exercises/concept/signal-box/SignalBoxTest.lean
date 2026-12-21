import LeanTest
import SignalBox

open LeanTest

def signalBoxTests : TestSuite :=
  (TestSuite.empty "SignalBox")
  |>.addTest "two carts" (do
      return assertEqual 70 (SignalBox.trainWeight [10, 20])) (taskId := some 1)
  |>.addTest "the engine alone" (do
      return assertEqual 40 (SignalBox.trainWeight ([] : List Nat))) (taskId := some 1)
  |>.addTest "one cart" (do
      return assertEqual 45 (SignalBox.trainWeight [5])) (taskId := some 1)
  |>.addTest "four carts" (do
      return assertEqual 140 (SignalBox.trainWeight [10, 20, 30, 40])) (taskId := some 1)
  |>.addTest "labels for two carts" (do
      return assertEqual ["cart 1: 10 stone", "cart 2: 20 stone"] (SignalBox.cartLabels [10, 20])) (taskId := some 2)
  |>.addTest "no carts" (do
      return assertEqual ([] : List String) (SignalBox.cartLabels ([] : List Nat))) (taskId := some 2)
  |>.addTest "three carts of the same weight" (do
      return assertEqual ["cart 1: 7 stone", "cart 2: 7 stone", "cart 3: 7 stone"] (SignalBox.cartLabels [7, 7, 7])) (taskId := some 2)
  |>.addTest "an empty cart in the middle" (do
      return assertEqual ["cart 1: 3 stone", "cart 2: 0 stone", "cart 3: 12 stone"] (SignalBox.cartLabels [3, 0, 12])) (taskId := some 2)
  |>.addTest "the helper starts at any number" (do
      return assertEqual ["cart 5: 8 stone", "cart 6: 9 stone"] (SignalBox.labelsFrom 5 [8, 9])) (taskId := some 2)
  |>.addTest "the lamp on the third cart" (do
      return assertEqual 30 (SignalBox.lampWeight [10, 20, 30])) (taskId := some 3)
  |>.addTest "the lamp on the engine" (do
      return assertEqual 40 (SignalBox.lampWeight ([] : List Nat))) (taskId := some 3)
  |>.addTest "the lamp on the only cart" (do
      return assertEqual 12 (SignalBox.lampWeight [12])) (taskId := some 3)
  |>.addTest "the heaviest cart is not the last" (do
      return assertEqual 6 (SignalBox.lampWeight [50, 6])) (taskId := some 3)
  |>.addTest "a light train" (do
      return assertEqual "clear" (SignalBox.signal 100 [10, 20])) (taskId := some 4)
  |>.addTest "a train too heavy for the bridge" (do
      return assertEqual "halt" (SignalBox.signal 60 [10, 20])) (taskId := some 4)
  |>.addTest "a train exactly at the limit" (do
      return assertEqual "clear" (SignalBox.signal 70 [10, 20])) (taskId := some 4)
  |>.addTest "one stone over the limit" (do
      return assertEqual "halt" (SignalBox.signal 69 [10, 20])) (taskId := some 4)
  |>.addTest "the engine alone on a weak bridge" (do
      return assertEqual "halt" (SignalBox.signal 39 ([] : List Nat))) (taskId := some 4)
  |>.addTest "the helper bears a weight at its limit" (do
      return assertEqual true (SignalBox.bears 50 50)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [signalBoxTests]
