import LeanTest
import ScrollCatalog

open LeanTest

def scrollCatalogTests : TestSuite :=
  (TestSuite.empty "ScrollCatalog")
  |>.addTest "scrolls are ordered by title" (do
      return assertEqual (Ordering.lt) (compare ({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll) { title := "Embers", scribe := "Juna of the Wend", year := 1815 })) (taskId := some 1)
  |>.addTest "then by scribe" (do
      return assertEqual (Ordering.gt) (compare ({ title := "Tides", scribe := "Wren of Saltmere", year := 1900 } : ScrollCatalog.Scroll) { title := "Tides", scribe := "Edda the Elder", year := 1890 })) (taskId := some 1)
  |>.addTest "then by year" (do
      return assertEqual (Ordering.lt) (compare ({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll) { title := "Deeps", scribe := "Fenn the Younger", year := 2021 })) (taskId := some 1)
  |>.addTest "equal scrolls" (do
      return assertEqual true (({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll) == { title := "Deeps", scribe := "Fenn the Younger", year := 1965 })) (taskId := some 1)
  |>.addTest "scrolls from different years" (do
      return assertEqual false (({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll) == { title := "Deeps", scribe := "Fenn the Younger", year := 2021 })) (taskId := some 1)
  |>.addTest "equal scrolls have equal hashes" (do
      return assertEqual true (hash ({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll) == hash ({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll))) (taskId := some 1)
  |>.addTest "a scroll" (do
      return assertEqual "Deeps by Fenn the Younger (1965)" (toString ({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll))) (taskId := some 2)
  |>.addTest "a scroll in interpolation" (do
      return assertEqual "Found: Embers by Juna of the Wend (1815)" (s!"Found: {({ title := "Embers", scribe := "Juna of the Wend", year := 1815 } : ScrollCatalog.Scroll)}")) (taskId := some 2)
  |>.addTest "two scrolls" (do
      return assertEqual ["Deeps by Fenn the Younger (1965)", "Embers by Juna of the Wend (1815)"] (ScrollCatalog.catalog ([{ title := "Embers", scribe := "Juna of the Wend", year := 1815 }, { title := "Deeps", scribe := "Fenn the Younger", year := 1965 }] : List ScrollCatalog.Scroll))) (taskId := some 3)
  |>.addTest "no scrolls" (do
      return assertEqual (([] : List String)) (ScrollCatalog.catalog (([] : List ScrollCatalog.Scroll)))) (taskId := some 3)
  |>.addTest "two copies of different years" (do
      return assertEqual ["Deeps by Fenn the Younger (1965)", "Deeps by Fenn the Younger (2021)", "Tides by Edda the Elder (1890)"] (ScrollCatalog.catalog ([{ title := "Deeps", scribe := "Fenn the Younger", year := 2021 }, { title := "Tides", scribe := "Edda the Elder", year := 1890 }, { title := "Deeps", scribe := "Fenn the Younger", year := 1965 }] : List ScrollCatalog.Scroll))) (taskId := some 3)
  |>.addTest "a later copy in other case" (do
      return assertEqual true (ScrollCatalog.sameScroll ({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll) ({ title := "DEEPS", scribe := "fenn the younger", year := 2021 } : ScrollCatalog.Scroll))) (taskId := some 4)
  |>.addTest "different scrolls" (do
      return assertEqual false (ScrollCatalog.sameScroll ({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll) ({ title := "Embers", scribe := "Juna of the Wend", year := 1815 } : ScrollCatalog.Scroll))) (taskId := some 4)
  |>.addTest "the same title by another scribe" (do
      return assertEqual false (ScrollCatalog.sameScroll ({ title := "Tides", scribe := "Wren of Saltmere", year := 1900 } : ScrollCatalog.Scroll) ({ title := "tides", scribe := "Edda the Elder", year := 1900 } : ScrollCatalog.Scroll))) (taskId := some 4)
  |>.addTest "two copies of one scroll" (do
      return assertEqual (some ({ title := "Embers", scribe := "Juna of the Wend", year := 1815 } : ScrollCatalog.Scroll)) (ScrollCatalog.mostCopies ([{ title := "Embers", scribe := "Juna of the Wend", year := 1815 }, { title := "Deeps", scribe := "Fenn the Younger", year := 1965 }, { title := "Embers", scribe := "Juna of the Wend", year := 1815 }] : List ScrollCatalog.Scroll))) (taskId := some 5)
  |>.addTest "no most-copied scroll without scrolls" (do
      return assertEqual ((none : Option ScrollCatalog.Scroll)) (ScrollCatalog.mostCopies (([] : List ScrollCatalog.Scroll)))) (taskId := some 5)
  |>.addTest "a tie goes to the first scroll in order" (do
      return assertEqual (some ({ title := "Deeps", scribe := "Fenn the Younger", year := 1965 } : ScrollCatalog.Scroll)) (ScrollCatalog.mostCopies ([{ title := "Embers", scribe := "Juna of the Wend", year := 1815 }, { title := "Deeps", scribe := "Fenn the Younger", year := 1965 }] : List ScrollCatalog.Scroll))) (taskId := some 5)
  |>.addTest "copies of different years are different scrolls" (do
      return assertEqual (some ({ title := "Tides", scribe := "Edda the Elder", year := 1890 } : ScrollCatalog.Scroll)) (ScrollCatalog.mostCopies ([{ title := "Deeps", scribe := "Fenn the Younger", year := 1965 }, { title := "Deeps", scribe := "Fenn the Younger", year := 2021 }, { title := "Tides", scribe := "Edda the Elder", year := 1890 }, { title := "Tides", scribe := "Edda the Elder", year := 1890 }] : List ScrollCatalog.Scroll))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [scrollCatalogTests]
