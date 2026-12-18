import LeanTest
import LibraryCatalog

open LeanTest

def libraryCatalogTests : TestSuite :=
  (TestSuite.empty "LibraryCatalog")
  |>.addTest "books are ordered by title" (do
      return assertEqual (Ordering.lt) (compare ({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book) { title := "Emma", author := "Jane Austen", year := 1815 })) (taskId := some 1)
  |>.addTest "then by author" (do
      return assertEqual (Ordering.gt) (compare ({ title := "Poems", author := "Walt Whitman", year := 1900 } : LibraryCatalog.Book) { title := "Poems", author := "Emily Dickinson", year := 1890 })) (taskId := some 1)
  |>.addTest "then by year" (do
      return assertEqual (Ordering.lt) (compare ({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book) { title := "Dune", author := "Frank Herbert", year := 2021 })) (taskId := some 1)
  |>.addTest "equal books" (do
      return assertEqual true (({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book) == { title := "Dune", author := "Frank Herbert", year := 1965 })) (taskId := some 1)
  |>.addTest "books from different years" (do
      return assertEqual false (({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book) == { title := "Dune", author := "Frank Herbert", year := 2021 })) (taskId := some 1)
  |>.addTest "equal books have equal hashes" (do
      return assertEqual true (hash ({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book) == hash ({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book))) (taskId := some 1)
  |>.addTest "a book" (do
      return assertEqual "Dune by Frank Herbert (1965)" (toString ({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book))) (taskId := some 2)
  |>.addTest "a book in interpolation" (do
      return assertEqual "New: Emma by Jane Austen (1815)" (s!"New: {({ title := "Emma", author := "Jane Austen", year := 1815 } : LibraryCatalog.Book)}")) (taskId := some 2)
  |>.addTest "two books" (do
      return assertEqual ["Dune by Frank Herbert (1965)", "Emma by Jane Austen (1815)"] (LibraryCatalog.catalog ([{ title := "Emma", author := "Jane Austen", year := 1815 }, { title := "Dune", author := "Frank Herbert", year := 1965 }] : List LibraryCatalog.Book))) (taskId := some 3)
  |>.addTest "no books" (do
      return assertEqual (([] : List String)) (LibraryCatalog.catalog (([] : List LibraryCatalog.Book)))) (taskId := some 3)
  |>.addTest "two editions" (do
      return assertEqual ["Dune by Frank Herbert (1965)", "Dune by Frank Herbert (2021)", "Poems by Emily Dickinson (1890)"] (LibraryCatalog.catalog ([{ title := "Dune", author := "Frank Herbert", year := 2021 }, { title := "Poems", author := "Emily Dickinson", year := 1890 }, { title := "Dune", author := "Frank Herbert", year := 1965 }] : List LibraryCatalog.Book))) (taskId := some 3)
  |>.addTest "a new edition in other case" (do
      return assertEqual true (LibraryCatalog.sameBook ({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book) ({ title := "DUNE", author := "frank herbert", year := 2021 } : LibraryCatalog.Book))) (taskId := some 4)
  |>.addTest "different books" (do
      return assertEqual false (LibraryCatalog.sameBook ({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book) ({ title := "Emma", author := "Jane Austen", year := 1815 } : LibraryCatalog.Book))) (taskId := some 4)
  |>.addTest "the same title by another author" (do
      return assertEqual false (LibraryCatalog.sameBook ({ title := "Poems", author := "Walt Whitman", year := 1900 } : LibraryCatalog.Book) ({ title := "poems", author := "Emily Dickinson", year := 1900 } : LibraryCatalog.Book))) (taskId := some 4)
  |>.addTest "two copies of one book" (do
      return assertEqual (some ({ title := "Emma", author := "Jane Austen", year := 1815 } : LibraryCatalog.Book)) (LibraryCatalog.mostCopies ([{ title := "Emma", author := "Jane Austen", year := 1815 }, { title := "Dune", author := "Frank Herbert", year := 1965 }, { title := "Emma", author := "Jane Austen", year := 1815 }] : List LibraryCatalog.Book))) (taskId := some 5)
  |>.addTest "no most-copied book without books" (do
      return assertEqual ((none : Option LibraryCatalog.Book)) (LibraryCatalog.mostCopies (([] : List LibraryCatalog.Book)))) (taskId := some 5)
  |>.addTest "a tie goes to the first book in order" (do
      return assertEqual (some ({ title := "Dune", author := "Frank Herbert", year := 1965 } : LibraryCatalog.Book)) (LibraryCatalog.mostCopies ([{ title := "Emma", author := "Jane Austen", year := 1815 }, { title := "Dune", author := "Frank Herbert", year := 1965 }] : List LibraryCatalog.Book))) (taskId := some 5)
  |>.addTest "editions are different books" (do
      return assertEqual (some ({ title := "Poems", author := "Emily Dickinson", year := 1890 } : LibraryCatalog.Book)) (LibraryCatalog.mostCopies ([{ title := "Dune", author := "Frank Herbert", year := 1965 }, { title := "Dune", author := "Frank Herbert", year := 2021 }, { title := "Poems", author := "Emily Dickinson", year := 1890 }, { title := "Poems", author := "Emily Dickinson", year := 1890 }] : List LibraryCatalog.Book))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [libraryCatalogTests]
