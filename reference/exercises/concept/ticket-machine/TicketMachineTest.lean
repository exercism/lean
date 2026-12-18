import LeanTest
import TicketMachine

open LeanTest

def ticketMachineTests : TestSuite :=
  (TestSuite.empty "TicketMachine")
  |>.addTest "from five" (do
      return assertEqual ((5, 6)) (Id.run (TicketMachine.nextTicket.run 5))) (taskId := some 1)
  |>.addTest "from ninety-nine" (do
      return assertEqual ((99, 100)) (Id.run (TicketMachine.nextTicket.run 99))) (taskId := some 1)
  |>.addTest "two tickets in a row" (do
      return assertEqual ((2, 3)) (Id.run ((do let _ ← TicketMachine.nextTicket; TicketMachine.nextTicket : StateM Nat Nat).run 1))) (taskId := some 1)
  |>.addTest "three tickets" (do
      return assertEqual (([10, 11, 12], 13)) (Id.run ((TicketMachine.issueTickets 3).run 10))) (taskId := some 2)
  |>.addTest "no tickets" (do
      return assertEqual ((([] : List Nat), 10)) (Id.run ((TicketMachine.issueTickets 0).run 10))) (taskId := some 2)
  |>.addTest "one ticket" (do
      return assertEqual (([0], 1)) (Id.run ((TicketMachine.issueTickets 1).run 0))) (taskId := some 2)
  |>.addTest "two customers" (do
      return assertEqual ((["Ana: 1", "Ben: 2"], 3)) (Id.run ((TicketMachine.labelCustomers ["Ana", "Ben"]).run 1))) (taskId := some 3)
  |>.addTest "no customers" (do
      return assertEqual ((([] : List String), 8)) (Id.run ((TicketMachine.labelCustomers []).run 8))) (taskId := some 3)
  |>.addTest "after other tickets" (do
      return assertEqual ((["Cleo: 7"], 8)) (Id.run ((do let _ ← TicketMachine.issueTickets 2; TicketMachine.labelCustomers ["Cleo"] : StateM Nat (List String)).run 5))) (taskId := some 3)
  |>.addTest "three customers" (do
      return assertEqual ((["Ana: 1", "Ben: 2", "Cleo: 3"], 4)) (TicketMachine.runDay 1 ["Ana", "Ben", "Cleo"])) (taskId := some 4)
  |>.addTest "one customer" (do
      return assertEqual ((["Dara: 40"], 41)) (TicketMachine.runDay 40 ["Dara"])) (taskId := some 4)
  |>.addTest "a quiet day" (do
      return assertEqual ((([] : List String), 12)) (TicketMachine.runDay 12 (([] : List String)))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [ticketMachineTests]
