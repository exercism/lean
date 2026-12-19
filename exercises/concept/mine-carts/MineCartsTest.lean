import LeanTest
import MineCarts

open LeanTest

def mineCartsTests : TestSuite :=
  (TestSuite.empty "MineCarts")
  |>.addTest "a train with two carts" (do
      return assertEqual 2 (MineCarts.cartCount ([⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩] : List MineCarts.Cart))) (taskId := some 1)
  |>.addTest "an empty train" (do
      return assertEqual 0 (MineCarts.cartCount ([] : List MineCarts.Cart))) (taskId := some 1)
  |>.addTest "a long train" (do
      return assertEqual 4 (MineCarts.cartCount ([⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩, ⟨"timber", 30, false⟩, ⟨"slag", 45, false⟩] : List MineCarts.Cart))) (taskId := some 1)
  |>.addTest "the weight of a train with two carts" (do
      return assertEqual 140 (MineCarts.totalWeight ([⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩] : List MineCarts.Cart))) (taskId := some 2)
  |>.addTest "the weight of an empty train" (do
      return assertEqual 0 (MineCarts.totalWeight ([] : List MineCarts.Cart))) (taskId := some 2)
  |>.addTest "the weight of a long train" (do
      return assertEqual 215 (MineCarts.totalWeight ([⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩, ⟨"timber", 30, false⟩, ⟨"slag", 45, false⟩] : List MineCarts.Cart))) (taskId := some 2)
  |>.addTest "a train with blasting powder" (do
      return assertEqual true (MineCarts.hasHazard ([⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩] : List MineCarts.Cart))) (taskId := some 3)
  |>.addTest "a safe train" (do
      return assertEqual false (MineCarts.hasHazard ([⟨"coal", 60, false⟩, ⟨"timber", 30, false⟩] : List MineCarts.Cart))) (taskId := some 3)
  |>.addTest "no hazard on an empty train" (do
      return assertEqual false (MineCarts.hasHazard ([] : List MineCarts.Cart))) (taskId := some 3)
  |>.addTest "the heaviest cart in the middle" (do
      return assertEqual (some 80) (MineCarts.heaviest ([⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩, ⟨"timber", 30, false⟩] : List MineCarts.Cart))) (taskId := some 4)
  |>.addTest "the heaviest cart first" (do
      return assertEqual (some 95) (MineCarts.heaviest ([⟨"iron", 95, false⟩, ⟨"powder", 80, true⟩] : List MineCarts.Cart))) (taskId := some 4)
  |>.addTest "a single cart" (do
      return assertEqual (some 30) (MineCarts.heaviest ([⟨"timber", 30, false⟩] : List MineCarts.Cart))) (taskId := some 4)
  |>.addTest "no heaviest cart on an empty train" (do
      return assertEqual (none) (MineCarts.heaviest ([] : List MineCarts.Cart))) (taskId := some 4)
  |>.addTest "adding two carts" (do
      return assertEqual ([⟨"gravel", 50, false⟩, ⟨"gravel", 50, false⟩, ⟨"coal", 60, false⟩] : List MineCarts.Cart) (MineCarts.addCarts 2 (⟨"gravel", 50, false⟩ : MineCarts.Cart) ([⟨"coal", 60, false⟩] : List MineCarts.Cart))) (taskId := some 5)
  |>.addTest "adding no carts" (do
      return assertEqual ([⟨"coal", 60, false⟩] : List MineCarts.Cart) (MineCarts.addCarts 0 (⟨"gravel", 50, false⟩ : MineCarts.Cart) ([⟨"coal", 60, false⟩] : List MineCarts.Cart))) (taskId := some 5)
  |>.addTest "building a train from nothing" (do
      return assertEqual ([⟨"powder", 80, true⟩, ⟨"powder", 80, true⟩, ⟨"powder", 80, true⟩] : List MineCarts.Cart) (MineCarts.addCarts 3 (⟨"powder", 80, true⟩ : MineCarts.Cart) ([] : List MineCarts.Cart))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [mineCartsTests]
