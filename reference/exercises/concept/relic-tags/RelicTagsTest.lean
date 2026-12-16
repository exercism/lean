import LeanTest
import RelicTags

open LeanTest

def relicTagsTests : TestSuite :=
  (TestSuite.empty "RelicTags")
  |>.addTest "from five" (do
      return assertEqual ((5, 6)) (Id.run (RelicTags.nextTag.run 5))) (taskId := some 1)
  |>.addTest "from ninety-nine" (do
      return assertEqual ((99, 100)) (Id.run (RelicTags.nextTag.run 99))) (taskId := some 1)
  |>.addTest "two tags in a row" (do
      return assertEqual ((2, 3)) (Id.run ((do let _ ← RelicTags.nextTag; RelicTags.nextTag : StateM Nat Nat).run 1))) (taskId := some 1)
  |>.addTest "three tags" (do
      return assertEqual (([10, 11, 12], 13)) (Id.run ((RelicTags.issueTags 3).run 10))) (taskId := some 2)
  |>.addTest "no tags" (do
      return assertEqual ((([] : List Nat), 10)) (Id.run ((RelicTags.issueTags 0).run 10))) (taskId := some 2)
  |>.addTest "one tag" (do
      return assertEqual (([0], 1)) (Id.run ((RelicTags.issueTags 1).run 0))) (taskId := some 2)
  |>.addTest "two finds" (do
      return assertEqual ((["dial: 1", "prism: 2"], 3)) (Id.run ((RelicTags.labelFinds ["dial", "prism"]).run 1))) (taskId := some 3)
  |>.addTest "no finds" (do
      return assertEqual ((([] : List String), 8)) (Id.run ((RelicTags.labelFinds []).run 8))) (taskId := some 3)
  |>.addTest "after other tags" (do
      return assertEqual ((["gear: 7"], 8)) (Id.run ((do let _ ← RelicTags.issueTags 2; RelicTags.labelFinds ["gear"] : StateM Nat (List String)).run 5))) (taskId := some 3)
  |>.addTest "three finds" (do
      return assertEqual ((["dial: 1", "prism: 2", "gear: 3"], 4)) (RelicTags.runDay 1 ["dial", "prism", "gear"])) (taskId := some 4)
  |>.addTest "one find" (do
      return assertEqual ((["key: 40"], 41)) (RelicTags.runDay 40 ["key"])) (taskId := some 4)
  |>.addTest "a day without finds" (do
      return assertEqual ((([] : List String), 12)) (RelicTags.runDay 12 (([] : List String)))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [relicTagsTests]
