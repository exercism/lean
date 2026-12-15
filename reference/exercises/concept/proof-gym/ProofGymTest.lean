import LeanTest
import ProofGym

open LeanTest

def proofGymTests : TestSuite :=
  (TestSuite.empty "ProofGym")
  |>.addTest "the given boxesFor is unchanged" (do
      return assertEqual 5 (ProofGym.boxesFor 25)) (taskId := some 1)
  |>.addTest "a dozen cookies need two boxes" (do
      return assertEqual true ((fun (_ : ProofGym.boxesFor 12 = 2) => true) ProofGym.dozen_boxes)) (taskId := some 1)
  |>.addTest "the given isHeavy is unchanged" (do
      return assertEqual false (ProofGym.isHeavy 4)) (taskId := some 2)
  |>.addTest "ten boxes go by van" (do
      return assertEqual true ((fun (_ : ProofGym.isHeavy 10 = true) => true) ProofGym.ten_heavy)) (taskId := some 2)
  |>.addTest "a partial box counts" (do
      return assertEqual true ((fun (_ : ProofGym.boxesFor 7 = 2 ∧ ProofGym.boxesFor 6 = 1) => true) ProofGym.round_up)) (taskId := some 3)
  |>.addTest "two boxes or three" (do
      return assertEqual true ((fun (_ : ProofGym.boxesFor 13 = 2 ∨ ProofGym.boxesFor 13 = 3) => true) ProofGym.thirteen_cookies)) (taskId := some 4)
  |>.addTest "the given standardOrders is unchanged" (do
      return assertEqual [6, 12, 18, 24] (ProofGym.standardOrders)) (taskId := some 5)
  |>.addTest "standard orders go by bike" (do
      return assertEqual true ((fun (_ : ∀ n ∈ ProofGym.standardOrders, ProofGym.isHeavy (ProofGym.boxesFor n) = false) => true) ProofGym.standard_by_bike)) (taskId := some 5)
  |>.addTest "small orders" (do
      return assertEqual true (ProofGym.allByBike [6, 12, 24])) (taskId := some 6)
  |>.addTest "one large order" (do
      return assertEqual false (ProofGym.allByBike [6, 30])) (taskId := some 6)
  |>.addTest "no orders" (do
      return assertEqual true (ProofGym.allByBike (([] : List Nat)))) (taskId := some 6)
  |>.addTest "an order just too large for the bike" (do
      return assertEqual false (ProofGym.allByBike [24, 25])) (taskId := some 6)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [proofGymTests]
