# Instructions

A busy bakery hands out numbered tickets, so that customers are served in order.
The machine's state is the number of the next ticket.

## 1. Take a ticket

Define `nextTicket`, a computation in `StateM Nat`.
It returns the number of the next ticket, and moves the machine on to the following number.

```lean
#eval nextTicket.run 5  -- (5, 6)
#eval nextTicket.run 99 -- (99, 100)
```

## 2. Issue several tickets

Define `issueTickets`, a function that takes a number of tickets.
It returns a computation in `StateM Nat` that issues that many tickets, and returns their numbers in order.

```lean
#eval (issueTickets 3).run 10 -- ([10, 11, 12], 13)
#eval (issueTickets 0).run 10 -- ([], 10)
```

## 3. Label the customers

Define `labelCustomers`, a function that takes a list of customer names.
It returns a computation in `StateM Nat` that gives each customer a ticket, in order, and returns a label `"<name>: <ticket>"` for each of them.

```lean
#eval (labelCustomers ["Ana", "Ben"]).run 1 -- (["Ana: 1", "Ben: 2"], 3)
#eval (labelCustomers []).run 8             -- ([], 8)
```

## 4. Run a day

Define `runDay`, a pure function with two parameters:

1. the number of the first ticket of the day,
2. the names of the day's customers.

It returns the labels of the customers, together with the number of the next ticket for the following day.

```lean
#eval runDay 1 ["Ana", "Ben", "Cleo"] -- (["Ana: 1", "Ben: 2", "Cleo: 3"], 4)
#eval runDay 40 ["Dara"]              -- (["Dara: 40"], 41)
```
