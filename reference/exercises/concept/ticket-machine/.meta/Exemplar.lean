namespace TicketMachine

def nextTicket : StateM Nat Nat :=
  getModify (· + 1)

def issueTickets (count : Nat) : StateM Nat (List Nat) := do
  let mut tickets := []
  for _ in 0...count do
    tickets := tickets ++ [← nextTicket]
  return tickets

def labelCustomers (names : List String) : StateM Nat (List String) :=
  names.mapM (fun name => do
    let ticket ← nextTicket
    return s!"{name}: {ticket}")

def runDay (start : Nat) (names : List String) : List String × Nat :=
  Id.run ((labelCustomers names).run start)

end TicketMachine
