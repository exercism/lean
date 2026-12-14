namespace TicketMachine

/- Returns the number of the next ticket, and moves the machine on. -/
def nextTicket : StateM Nat Nat :=
  sorry -- replace `sorry` with your implementation

/- Issues `count` tickets, and returns their numbers. -/
def issueTickets (count : Nat) : StateM Nat (List Nat) :=
  sorry -- replace `sorry` with your implementation

/- Gives each customer in `names` a ticket, and returns their labels. -/
def labelCustomers (names : List String) : StateM Nat (List String) :=
  sorry -- replace `sorry` with your implementation

/- Returns the labels of the day's customers, and the next ticket number.
   Arguments:
   1. `start`: the number of the first ticket of the day
   2. `names`: the names of the day's customers
-/
def runDay (start : Nat) (names : List String) : List String × Nat :=
  sorry -- replace `sorry` with your implementation

end TicketMachine
