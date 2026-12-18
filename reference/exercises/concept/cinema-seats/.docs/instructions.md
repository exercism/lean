# Instructions

You are writing the booking system of a small cinema.
Each row of seats is an array of `Bool`: `true` for a seat that is taken, and `false` for a free seat.
Seats are numbered from `0`.

## 1. Look up a seat

Define `seatAt`, a function with two parameters:

1. a row,
2. a seat number.

It returns `"taken"` or `"free"`, or `"no such seat"` if the row is too short.

```lean
#eval seatAt #[true, false, true] 1 -- "free"
#eval seatAt #[true, false, true] 7 -- "no such seat"
```

## 2. Book a seat

Define `book`, a function with two parameters:

1. a row,
2. a seat number.

It returns the row with that seat taken.
If there is no such seat, the row is unchanged.

```lean
#eval book #[true, false, true] 1 -- #[true, true, true]
#eval book #[true, false, true] 5 -- #[true, false, true]
```

## 3. Count the free seats

Define `freeSeats`, a function that takes a row.
It returns how many seats in the row are free.

```lean
#eval freeSeats #[true, false, false, true] -- 2
#eval freeSeats #[]                         -- 0
```

## 4. Find the best seat

The best seats are in the middle of the row.
The middle seat has the number of seats in the row divided by `2`.

Define `bestFreeSeat`, a function that takes a row.
It returns the number of the free seat closest to the middle seat, or `none` if no seat is free.
When two free seats are equally close, it returns the one with the lower number.

```lean
#eval bestFreeSeat #[true, false, false, true, false] -- some 2
#eval bestFreeSeat #[false, true, true, true, false]  -- some 0
#eval bestFreeSeat #[true, true]                      -- none
```
