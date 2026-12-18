import LeanTest
import StorageLocker

open LeanTest

def storageLockerTests : TestSuite :=
  (TestSuite.empty "StorageLocker")
  |>.addTest "a second item" (do
      return assertEqual ({ number := 7, items := ["tent", "bicycle"] } : StorageLocker.Locker String) (StorageLocker.store ({ number := 7, items := ["tent"] } : StorageLocker.Locker String) "bicycle")) (taskId := some 1)
  |>.addTest "a number in an empty locker" (do
      return assertEqual ({ number := 2, items := [40] } : StorageLocker.Locker Nat) (StorageLocker.store ({ number := 2, items := [] } : StorageLocker.Locker Nat) 40)) (taskId := some 1)
  |>.addTest "a third item goes last" (do
      return assertEqual ({ number := 9, items := [true, true, false] } : StorageLocker.Locker Bool) (StorageLocker.store ({ number := 9, items := [true, true] } : StorageLocker.Locker Bool) false)) (taskId := some 1)
  |>.addTest "two lockers with items" (do
      return assertEqual ((({ number := 1, items := ["kayak", "oar"] } : StorageLocker.Locker String), ({ number := 2, items := ["tent"] } : StorageLocker.Locker String))) (StorageLocker.swapContents ({ number := 1, items := ["tent"] } : StorageLocker.Locker String) ({ number := 2, items := ["kayak", "oar"] } : StorageLocker.Locker String))) (taskId := some 2)
  |>.addTest "an empty locker" (do
      return assertEqual ((({ number := 5, items := [1, 2] } : StorageLocker.Locker Nat), ({ number := 6, items := [] } : StorageLocker.Locker Nat))) (StorageLocker.swapContents ({ number := 5, items := [] } : StorageLocker.Locker Nat) ({ number := 6, items := [1, 2] } : StorageLocker.Locker Nat))) (taskId := some 2)
  |>.addTest "strings to numbers" (do
      return assertEqual ({ number := 3, items := [4, 5] } : StorageLocker.Locker Nat) (StorageLocker.mapLocker (String.length) ({ number := 3, items := ["tent", "kayak"] } : StorageLocker.Locker String))) (taskId := some 3)
  |>.addTest "numbers to numbers" (do
      return assertEqual ({ number := 4, items := [2, 4, 6] } : StorageLocker.Locker Nat) (StorageLocker.mapLocker (fun (n : Nat) => n * 2) ({ number := 4, items := [1, 2, 3] } : StorageLocker.Locker Nat))) (taskId := some 3)
  |>.addTest "mapping an empty locker" (do
      return assertEqual ({ number := 8, items := [] } : StorageLocker.Locker Bool) (StorageLocker.mapLocker (fun (n : Nat) => n > 2) ({ number := 8, items := [] } : StorageLocker.Locker Nat))) (taskId := some 3)
  |>.addTest "the first of two items" (do
      return assertEqual (some ("tent", ({ number := 7, items := ["bicycle"] } : StorageLocker.Locker String))) (StorageLocker.takeOut ({ number := 7, items := ["tent", "bicycle"] } : StorageLocker.Locker String))) (taskId := some 4)
  |>.addTest "nothing to take out of an empty locker" (do
      return assertEqual ((none : Option (Nat × StorageLocker.Locker Nat))) (StorageLocker.takeOut ({ number := 2, items := [] } : StorageLocker.Locker Nat))) (taskId := some 4)
  |>.addTest "the last item" (do
      return assertEqual (some (10, ({ number := 3, items := [] } : StorageLocker.Locker Nat))) (StorageLocker.takeOut ({ number := 3, items := [10] } : StorageLocker.Locker Nat))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [storageLockerTests]
