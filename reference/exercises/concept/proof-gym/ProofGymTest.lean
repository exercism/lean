import LeanTest
import ProofGym

open LeanTest

def proofGymTests : TestSuite :=
  (TestSuite.empty "ProofGym")
  |>.addTest "double three is six" (do
      return assertEqual true ((fun (_ : ProofGym.double 3 = 6) => true) ProofGym.double_three)) (taskId := some 1)
  |>.addTest "three is small" (do
      return assertEqual true ((fun (_ : ProofGym.isSmall 3 = true) => true) ProofGym.small_three)) (taskId := some 2)
  |>.addTest "two facts at once" (do
      return assertEqual true ((fun (_ : ProofGym.double 2 = 4 ∧ ProofGym.isSmall 4 = true) => true) ProofGym.double_and_small)) (taskId := some 3)
  |>.addTest "one of two" (do
      return assertEqual true ((fun (_ : ProofGym.double 1 = 3 ∨ ProofGym.double 1 = 2) => true) ProofGym.double_one)) (taskId := some 4)
  |>.addTest "all squares are below twenty" (do
      return assertEqual true ((fun (_ : ∀ x ∈ ProofGym.squares, x < 20) => true) ProofGym.squares_below)) (taskId := some 5)
  |>.addTest "small numbers" (do
      return assertEqual true (ProofGym.allSmall [1, 2, 3])) (taskId := some 6)
  |>.addTest "a large number" (do
      return assertEqual false (ProofGym.allSmall [1, 20])) (taskId := some 6)
  |>.addTest "no numbers" (do
      return assertEqual true (ProofGym.allSmall (([] : List Nat)))) (taskId := some 6)
  |>.addTest "ten is not small" (do
      return assertEqual false (ProofGym.allSmall [9, 10])) (taskId := some 6)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [proofGymTests]
