import LeanTest
import ClueList

open LeanTest

def clueListTests : TestSuite :=
  (TestSuite.empty "ClueList")
  |>.addTest "adding a new lead" (do
      return assertEqual ["stair", "shaft", "well"] (ClueList.addLead "stair" ["shaft", "well"])) (taskId := some 1)
  |>.addTest "adding a lead that is already there" (do
      return assertEqual ["shaft", "well"] (ClueList.addLead "shaft" ["shaft", "well"])) (taskId := some 1)
  |>.addTest "adding a lead that is at the end" (do
      return assertEqual ["shaft", "well"] (ClueList.addLead "well" ["shaft", "well"])) (taskId := some 1)
  |>.addTest "adding to an empty list" (do
      return assertEqual ["forge"] (ClueList.addLead "forge" ([]))) (taskId := some 1)
  |>.addTest "the next lead" (do
      return assertEqual "shaft" (ClueList.nextLead ["shaft", "well"])) (taskId := some 2)
  |>.addTest "an empty list" (do
      return assertEqual "nothing to follow" (ClueList.nextLead ([]))) (taskId := some 2)
  |>.addTest "describing an empty list" (do
      return assertEqual "empty" (ClueList.describe ([]))) (taskId := some 3)
  |>.addTest "one lead" (do
      return assertEqual "only shaft" (ClueList.describe ["shaft"])) (taskId := some 3)
  |>.addTest "two leads" (do
      return assertEqual "shaft and well" (ClueList.describe ["shaft", "well"])) (taskId := some 3)
  |>.addTest "three leads" (do
      return assertEqual "shaft and 2 more" (ClueList.describe ["shaft", "well", "stair"])) (taskId := some 3)
  |>.addTest "five leads" (do
      return assertEqual "forge and 4 more" (ClueList.describe ["forge", "shaft", "well", "stair", "vault"])) (taskId := some 3)
  |>.addTest "a party that cannot follow every lead" (do
      return assertEqual ((["shaft", "well"], ["stair"])) (ClueList.splitForParty ["shaft", "well", "stair"] 2)) (taskId := some 4)
  |>.addTest "a party that can follow more leads than there are" (do
      return assertEqual ((["shaft"], [])) (ClueList.splitForParty ["shaft"] 5)) (taskId := some 4)
  |>.addTest "a party that can follow exactly the leads on the list" (do
      return assertEqual ((["shaft", "forge"], [])) (ClueList.splitForParty ["shaft", "forge"] 2)) (taskId := some 4)
  |>.addTest "a party that follows nothing" (do
      return assertEqual (([], ["shaft", "forge"])) (ClueList.splitForParty ["shaft", "forge"] 0)) (taskId := some 4)
  |>.addTest "the first lead" (do
      return assertEqual "shaft" (ClueList.leadAt ["shaft", "well", "stair"] 1)) (taskId := some 5)
  |>.addTest "a lead in the middle" (do
      return assertEqual "well" (ClueList.leadAt ["shaft", "well", "stair"] 2)) (taskId := some 5)
  |>.addTest "the last lead" (do
      return assertEqual "stair" (ClueList.leadAt ["shaft", "well", "stair"] 3)) (taskId := some 5)
  |>.addTest "a number past the end of the list" (do
      return assertEqual "no such lead" (ClueList.leadAt ["shaft"] 3)) (taskId := some 5)
  |>.addTest "a lead on an empty list" (do
      return assertEqual "no such lead" (ClueList.leadAt ([]) 1)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [clueListTests]
