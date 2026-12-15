import LeanTest
import CinemaSeats

open LeanTest

def cinemaSeatsTests : TestSuite :=
  (TestSuite.empty "CinemaSeats")
  |>.addTest "a free seat" (do
      return assertEqual "free" (CinemaSeats.seatAt (#[true, false, true]) 1)) (taskId := some 1)
  |>.addTest "a taken seat" (do
      return assertEqual "taken" (CinemaSeats.seatAt (#[true, false, true]) 2)) (taskId := some 1)
  |>.addTest "a seat beyond the row" (do
      return assertEqual "no such seat" (CinemaSeats.seatAt (#[true, false, true]) 7)) (taskId := some 1)
  |>.addTest "an empty row" (do
      return assertEqual "no such seat" (CinemaSeats.seatAt ((#[] : Array Bool)) 0)) (taskId := some 1)
  |>.addTest "booking a free seat" (do
      return assertEqual (#[true, true, true]) (CinemaSeats.book (#[true, false, true]) 1)) (taskId := some 2)
  |>.addTest "booking a seat beyond the row" (do
      return assertEqual (#[true, false, true]) (CinemaSeats.book (#[true, false, true]) 5)) (taskId := some 2)
  |>.addTest "a seat that is already taken" (do
      return assertEqual (#[true, false]) (CinemaSeats.book (#[true, false]) 0)) (taskId := some 2)
  |>.addTest "the last seat" (do
      return assertEqual (#[false, false, true]) (CinemaSeats.book (#[false, false, false]) 2)) (taskId := some 2)
  |>.addTest "two free seats" (do
      return assertEqual 2 (CinemaSeats.freeSeats (#[true, false, false, true]))) (taskId := some 3)
  |>.addTest "no free seats in an empty row" (do
      return assertEqual 0 (CinemaSeats.freeSeats ((#[] : Array Bool)))) (taskId := some 3)
  |>.addTest "a full row" (do
      return assertEqual 0 (CinemaSeats.freeSeats (#[true, true, true]))) (taskId := some 3)
  |>.addTest "the middle seat is free" (do
      return assertEqual (some 2) (CinemaSeats.bestFreeSeat (#[true, false, false, true, false]))) (taskId := some 4)
  |>.addTest "a tie goes to the lower number" (do
      return assertEqual (some 0) (CinemaSeats.bestFreeSeat (#[false, true, true, true, false]))) (taskId := some 4)
  |>.addTest "no best seat in a full row" (do
      return assertEqual ((none : Option Nat)) (CinemaSeats.bestFreeSeat (#[true, true]))) (taskId := some 4)
  |>.addTest "no best seat in an empty row" (do
      return assertEqual ((none : Option Nat)) (CinemaSeats.bestFreeSeat ((#[] : Array Bool)))) (taskId := some 4)
  |>.addTest "an even number of seats" (do
      return assertEqual (some 1) (CinemaSeats.bestFreeSeat (#[false, false, true, false]))) (taskId := some 4)
  |>.addTest "a seat after the middle" (do
      return assertEqual (some 3) (CinemaSeats.bestFreeSeat (#[false, true, true, false, true, true]))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [cinemaSeatsTests]
