import LeanTest
import TwoWitnesses

open LeanTest

def twoWitnessesTests : TestSuite :=
  (TestSuite.empty "TwoWitnesses")
  |>.addTest "at the gate and saw clearly is credible" (do
      return assertEqual true (TwoWitnesses.isCredible true true)) (taskId := some 1)
  |>.addTest "at the gate but did not see clearly is not credible" (do
      return assertEqual false (TwoWitnesses.isCredible true false)) (taskId := some 1)
  |>.addTest "saw clearly but was not at the gate is not credible" (do
      return assertEqual false (TwoWitnesses.isCredible false true)) (taskId := some 1)
  |>.addTest "knew Ilva is worth asking" (do
      return assertEqual true (TwoWitnesses.worthAsking true false)) (taskId := some 2)
  |>.addTest "lives nearby is worth asking" (do
      return assertEqual true (TwoWitnesses.worthAsking false true)) (taskId := some 2)
  |>.addTest "neither knew Ilva nor lives nearby is not worth asking" (do
      return assertEqual false (TwoWitnesses.worthAsking false false)) (taskId := some 2)
  |>.addTest "had company means she did not leave alone" (do
      return assertEqual false (TwoWitnesses.leftAlone true)) (taskId := some 3)
  |>.addTest "no company means she left alone" (do
      return assertEqual true (TwoWitnesses.leftAlone false)) (taskId := some 3)
  |>.addTest "both answered yes" (do
      return assertEqual true (TwoWitnesses.accountsAgree true true)) (taskId := some 4)
  |>.addTest "the answers differ" (do
      return assertEqual false (TwoWitnesses.accountsAgree true false)) (taskId := some 4)
  |>.addTest "both answered no" (do
      return assertEqual true (TwoWitnesses.accountsAgree false false)) (taskId := some 4)
  |>.addTest "only the lamplighter saw her" (do
      return assertEqual true (TwoWitnesses.onlyOneSawHer true false)) (taskId := some 5)
  |>.addTest "both claim to have seen her" (do
      return assertEqual false (TwoWitnesses.onlyOneSawHer true true)) (taskId := some 5)
  |>.addTest "neither saw her" (do
      return assertEqual false (TwoWitnesses.onlyOneSawHer false false)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [twoWitnessesTests]
