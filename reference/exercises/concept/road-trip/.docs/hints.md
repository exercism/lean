# Hints

## General

- [Floating-Point Numbers][float] in the Lean reference lists the functions on `Float`.

## 1. Calculate the fuel needed

- The distance is a `Nat`, so turn it into a `Float` with `toFloat` before you multiply.

## 2. Calculate the fuel cost

- You can call `fuelNeeded` from `fuelCost`.

## 3. Calculate the driving time

- Time is distance divided by speed.

## 4. Count the refuelling stops

- First work out how many kilometres one full tank lasts.
- The number of tanks the trip needs is the distance divided by that, rounded up with `ceil`.
- `toUInt64` and `toNat` turn a whole `Float` into a `Nat`.

[float]: https://lean-lang.org/doc/reference/latest/Basic-Types/Floating-Point-Numbers/
