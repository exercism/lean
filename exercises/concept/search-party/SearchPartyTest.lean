import LeanTest
import SearchParty

open LeanTest

/-- Runs `test` with a whistle: a promise that the test resolves.
    If the whistle is still silent after a second, it is resolved with `late`,
    so that a solution that waits too early fails its test, and does not wait forever. -/
def withWhistle [Nonempty α] (late : α) (test : IO.Promise α → IO β) : IO β := do
  let whistle ← IO.Promise.new
  let watchdog ← IO.asTask do
    for _ in [0:100] do
      if ← IO.checkCanceled then return
      IO.sleep 10
    whistle.resolve late
  let result ← test whistle
  IO.cancel watchdog
  return result

def searchPartyTests : TestSuite :=
  (TestSuite.empty "SearchParty")
  |>.addTest "a gallery with some empty niches" (do
      return assertEqual 2 ((SearchParty.survey ["lamp", "empty", "plate", "empty"]).get)) (taskId := some 1)
  |>.addTest "a gallery of empty niches" (do
      return assertEqual 0 ((SearchParty.survey ["empty", "empty", "empty"]).get)) (taskId := some 1)
  |>.addTest "a gallery without niches" (do
      return assertEqual 0 ((SearchParty.survey []).get)) (taskId := some 1)
  |>.addTest "a full gallery" (do
      return assertEqual 5 ((SearchParty.survey ["gear", "lens", "lamp", "plate", "lamp"]).get)) (taskId := some 1)
  |>.addTest "a long gallery" (do
      return assertEqual 40000 ((SearchParty.survey (List.replicate 20000 "lamp" ++ ["empty"] ++ List.replicate 20000 "lamp")).get)) (taskId := some 1)
  |>.addTest "four galleries" (do
      return assertEqual ([1, 0, 3, 0]) (SearchParty.surveyAll [["lamp", "empty"], ["empty"], ["plate", "gear", "lens"], []])) (taskId := some 2)
  |>.addTest "no galleries" (do
      return assertEqual (([] : List Nat)) (SearchParty.surveyAll [])) (taskId := some 2)
  |>.addTest "one gallery" (do
      return assertEqual ([2]) (SearchParty.surveyAll [["empty", "urn", "urn"]])) (taskId := some 2)
  |>.addTest "four long galleries" (do
      return assertEqual ([20000, 0, 40000, 20000]) (SearchParty.surveyAll [List.replicate 20000 "lamp", List.replicate 20000 "empty", List.replicate 20000 "lamp" ++ List.replicate 20000 "lamp", "empty" :: List.replicate 20000 "lamp"])) (taskId := some 2)
  |>.addTest "a report on a finished search" (do
      return assertEqual "Brann found 0" ((SearchParty.report "Brann" (Task.pure 0)).get)) (taskId := some 3)
  |>.addTest "a report on a running search" (do
      return assertEqual "Tobin found 2" ((SearchParty.report "Tobin" (SearchParty.survey ["lamp", "empty", "plate"])).get)) (taskId := some 3)
  |>.addTest "a report on a long gallery" (do
      return assertEqual "Sefa found 20000" ((SearchParty.report "Sefa" (SearchParty.survey (List.replicate 20000 "lamp"))).get)) (taskId := some 3)
  |>.addTest "a report does not wait for the searcher" (do
      return assertEqual ((false, "Brann found 4")) ((← withWhistle 0 fun whistle => do let line := SearchParty.report "Brann" whistle.result!; let early ← IO.hasFinished line; whistle.resolve 4; pure (early, line.get)))) (taskId := some 3)
  |>.addTest "everyone has a word" (do
      return assertEqual (["nothing but dust", "a brass gear", "two lamps"]) ((← SearchParty.muster [pure "nothing but dust", pure "a brass gear", pure "two lamps"]))) (taskId := some 4)
  |>.addTest "nobody went" (do
      return assertEqual (([] : List String)) ((← SearchParty.muster []))) (taskId := some 4)
  |>.addTest "a searcher whose lamp went out" (do
      return assertEqual (["a cracked lens", "lost: the lamp went out"]) ((← SearchParty.muster [pure "a cracked lens", throw (IO.userError "the lamp went out")]))) (taskId := some 4)
  |>.addTest "an error does not stop the others" (do
      return assertEqual (["lost: the floor gave way", "a row of urns", "lost: no air", "a sealed jar"]) ((← SearchParty.muster [throw (IO.userError "the floor gave way"), pure "a row of urns", throw (IO.userError "no air"), pure "a sealed jar"]))) (taskId := some 4)
  |>.addTest "a searcher that waits for a later one" (do
      return assertEqual (["Sefa heard Brann", "Brann blew the whistle"]) ((← withWhistle "nobody" fun whistle => SearchParty.muster [(do let name ← IO.wait whistle.result!; pure s!"Sefa heard {name}"), (do whistle.resolve "Brann"; pure "Brann blew the whistle")]))) (taskId := some 4)
  |>.addTest "searchers that pass a word along" (do
      return assertEqual (["Tobin heard gold!", "Sefa heard gold", "Brann said gold"]) ((← withWhistle "nothing" fun first => withWhistle "nothing" fun second => SearchParty.muster [(do let word ← IO.wait second.result!; pure s!"Tobin heard {word}"), (do let word ← IO.wait first.result!; second.resolve (word ++ "!"); pure s!"Sefa heard {word}"), (do first.resolve "gold"; pure "Brann said gold")]))) (taskId := some 4)
  |>.addTest "everyone is back" (do
      return assertEqual (([] : List String)) ((← SearchParty.stragglers [("Tobin", Task.pure 3), ("Sefa", Task.pure 0)]))) (taskId := some 5)
  |>.addTest "one searcher is still out" (do
      return assertEqual (["Brann"]) ((← withWhistle 0 fun whistle => do let names ← SearchParty.stragglers [("Tobin", Task.pure 3), ("Brann", whistle.result!), ("Sefa", Task.pure 0)]; whistle.resolve 5; pure names))) (taskId := some 5)
  |>.addTest "two searchers are still out" (do
      return assertEqual (["Sefa", "Brann"]) ((← withWhistle "" fun whistle => do let names ← SearchParty.stragglers [("Sefa", whistle.result!), ("Tobin", Task.pure "dust"), ("Brann", whistle.result!.map String.capitalize)]; whistle.resolve "gears"; pure names))) (taskId := some 5)
  |>.addTest "nobody went out" (do
      return assertEqual (([] : List String)) ((← SearchParty.stragglers ([] : List (String × Task Nat))))) (taskId := some 5)
  |>.addTest "a searcher who came back in the meantime" (do
      return assertEqual ((["Tobin"], ([] : List String))) ((← withWhistle 0 fun whistle => do let crew := [("Tobin", whistle.result!), ("Brann", Task.pure 1)]; let before ← SearchParty.stragglers crew; whistle.resolve 2; let _ ← IO.wait whistle.result!; let after ← SearchParty.stragglers crew; pure (before, after)))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [searchPartyTests]
