import LeanTest
import FadedInscriptions

open LeanTest

def fadedInscriptionsTests : TestSuite :=
  (TestSuite.empty "FadedInscriptions")
  |>.addTest "adding one to every item" (do
      return assertEqual ({ label := "II", items := [2, 3, 4] } : FadedInscriptions.Shelf Nat) ((· + 1) <$> ({ label := "II", items := [1, 2, 3] } : FadedInscriptions.Shelf Nat))) (taskId := some 1)
  |>.addTest "changing the type of the items" (do
      return assertEqual ({ label := "III", items := [3, 4] } : FadedInscriptions.Shelf Nat) (String.length <$> ({ label := "III", items := ["oil", "wick"] } : FadedInscriptions.Shelf String))) (taskId := some 1)
  |>.addTest "an empty shelf" (do
      return assertEqual ({ label := "VI", items := [] } : FadedInscriptions.Shelf Nat) ((· + 1) <$> ({ label := "VI", items := [] } : FadedInscriptions.Shelf Nat))) (taskId := some 1)
  |>.addTest "the items keep their order" (do
      return assertEqual ({ label := "VII", items := ["c!", "a!", "b!"] } : FadedInscriptions.Shelf String) ((· ++ "!") <$> ({ label := "VII", items := ["c", "a", "b"] } : FadedInscriptions.Shelf String))) (taskId := some 1)
  |>.addTest "a clear reading" (do
      return assertEqual (FadedInscriptions.Reading.clear 8) ((· * 2) <$> FadedInscriptions.Reading.clear 4)) (taskId := some 2)
  |>.addTest "a faded reading keeps its doubt" (do
      return assertEqual (FadedInscriptions.Reading.faded 42 "or 27") ((· * 2) <$> FadedInscriptions.Reading.faded 21 "or 27")) (taskId := some 2)
  |>.addTest "a lost reading stays lost" (do
      return assertEqual (FadedInscriptions.Reading.lost : FadedInscriptions.Reading Nat) ((· * 2) <$> (FadedInscriptions.Reading.lost : FadedInscriptions.Reading Nat))) (taskId := some 2)
  |>.addTest "a reading of another type" (do
      return assertEqual (FadedInscriptions.Reading.faded 9 "or noon lens") (String.length <$> FadedInscriptions.Reading.faded "moon lens" "or noon lens")) (taskId := some 2)
  |>.addTest "a list of texts" (do
      return assertEqual ["Burning glass.", "Moon lens."] (FadedInscriptions.fairCopy ["burning glass", "moon lens"])) (taskId := some 3)
  |>.addTest "a clear reading of a text" (do
      return assertEqual (FadedInscriptions.Reading.clear "Moon lens.") (FadedInscriptions.fairCopy (FadedInscriptions.Reading.clear "moon lens"))) (taskId := some 3)
  |>.addTest "an option" (do
      return assertEqual (some "Sun dial.") (FadedInscriptions.fairCopy (some "sun dial"))) (taskId := some 3)
  |>.addTest "a shelf of texts" (do
      return assertEqual ({ label := "VIII", items := ["Reed pen.", "Ink."] } : FadedInscriptions.Shelf String) (FadedInscriptions.fairCopy ({ label := "VIII", items := ["reed pen", "Ink"] } : FadedInscriptions.Shelf String))) (taskId := some 3)
  |>.addTest "nothing to copy" (do
      return assertEqual (none : Option String) (FadedInscriptions.fairCopy (none : Option String))) (taskId := some 3)
  |>.addTest "a shelf of numbers" (do
      return assertEqual ({ label := "II", items := [("II", 7), ("II", 9)] } : FadedInscriptions.Shelf (String × Nat)) (FadedInscriptions.withShelfMark ({ label := "II", items := [7, 9] } : FadedInscriptions.Shelf Nat))) (taskId := some 4)
  |>.addTest "a shelf without items" (do
      return assertEqual ({ label := "V", items := [] } : FadedInscriptions.Shelf (String × Nat)) (FadedInscriptions.withShelfMark ({ label := "V", items := [] } : FadedInscriptions.Shelf Nat))) (taskId := some 4)
  |>.addTest "a marked shelf of texts" (do
      return assertEqual ({ label := "IX", items := [("IX", "quill")] } : FadedInscriptions.Shelf (String × String)) (FadedInscriptions.withShelfMark ({ label := "IX", items := ["quill"] } : FadedInscriptions.Shelf String))) (taskId := some 4)
  |>.addTest "a shelf with every kind of reading" (do
      return assertEqual ({ label := "IV", items := [.clear 13, .faded 9 "or noon lens", .lost] } : FadedInscriptions.Shelf (FadedInscriptions.Reading Nat)) (FadedInscriptions.runeCounts ({ label := "IV", items := [.clear "burning glass", .faded "moon lens" "or noon lens", .lost] } : FadedInscriptions.Shelf (FadedInscriptions.Reading String)))) (taskId := some 5)
  |>.addTest "a shelf without readings" (do
      return assertEqual ({ label := "V", items := [] } : FadedInscriptions.Shelf (FadedInscriptions.Reading Nat)) (FadedInscriptions.runeCounts { label := "V", items := [] })) (taskId := some 5)
  |>.addTest "an empty text" (do
      return assertEqual ({ label := "X", items := [.clear 0, .clear 4] } : FadedInscriptions.Shelf (FadedInscriptions.Reading Nat)) (FadedInscriptions.runeCounts { label := "X", items := [.clear "", .clear "rune"] })) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [fadedInscriptionsTests]
