import LeanTest
import SevenLanterns

open LeanTest

def sevenLanternsTests : TestSuite :=
  (TestSuite.empty "SevenLanterns")
  |>.addTest "the first lantern" (do
      return assertEqual "Dawn" (SevenLanterns.lanternName 0)) (taskId := some 1)
  |>.addTest "the last lantern" (do
      return assertEqual "Star" (SevenLanterns.lanternName 6)) (taskId := some 1)
  |>.addTest "a lantern in the middle" (do
      return assertEqual "Stone" (SevenLanterns.lanternName 3)) (taskId := some 1)
  |>.addTest "the next lantern in the ring" (do
      return assertEqual ((3 : Fin 7)) (SevenLanterns.nextLantern 2)) (taskId := some 2)
  |>.addTest "after the last lantern comes the first" (do
      return assertEqual ((0 : Fin 7)) (SevenLanterns.nextLantern 6)) (taskId := some 2)
  |>.addTest "the lantern before the last" (do
      return assertEqual ((6 : Fin 7)) (SevenLanterns.nextLantern 5)) (taskId := some 2)
  |>.addTest "a second offering" (do
      return assertEqual ((#v[[], ["coin", "salt"], [], [], [], [], []] : Vector (List String) 7)) (SevenLanterns.addOffering (#v[[], ["coin"], [], [], [], [], []] : Vector (List String) 7) 1 "salt")) (taskId := some 3)
  |>.addTest "an offering at the last lantern" (do
      return assertEqual ((#v[[], [], [], [], [], [], ["oil"]] : Vector (List String) 7)) (SevenLanterns.addOffering (#v[[], [], [], [], [], [], []] : Vector (List String) 7) 6 "oil")) (taskId := some 3)
  |>.addTest "other lanterns are unchanged" (do
      return assertEqual ((#v[["chalk", "lamp wick"], [], ["key"], [], [], [], []] : Vector (List String) 7)) (SevenLanterns.addOffering (#v[["chalk"], [], ["key"], [], [], [], []] : Vector (List String) 7) 0 "lamp wick")) (taskId := some 3)
  |>.addTest "lantern number 0" (do
      return assertEqual (some 0) (SevenLanterns.toLantern 0)) (taskId := some 4)
  |>.addTest "a lantern number in the middle" (do
      return assertEqual (some 3) (SevenLanterns.toLantern 3)) (taskId := some 4)
  |>.addTest "the last lantern number" (do
      return assertEqual (some 6) (SevenLanterns.toLantern 6)) (taskId := some 4)
  |>.addTest "just past the last lantern" (do
      return assertEqual ((none : Option (Fin 7))) (SevenLanterns.toLantern 7)) (taskId := some 4)
  |>.addTest "no such lantern" (do
      return assertEqual ((none : Option (Fin 7))) (SevenLanterns.toLantern 9)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [sevenLanternsTests]
