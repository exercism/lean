# Instructions

You are planning a road trip in an old car.
You want to know how much fuel you need, how much it will cost, and how long you will be on the road.

A car's fuel use is given in liters per 100 kilometers.
Distances are always whole kilometers.

## 1. Calculate the fuel needed

Define `fuelNeeded`, a function with two parameters: the distance in kilometers (a `Nat`), and the car's fuel use in liters per 100 kilometers (a `Float`).
It returns how many liters of fuel the trip needs.

```lean
#eval fuelNeeded 250 6.0 -- 15.000000
#eval fuelNeeded 120 7.5 -- 9.000000
```

## 2. Calculate the fuel cost

Define `fuelCost`, a function with three parameters: the distance in kilometers, the car's fuel use, and the price of one liter of fuel.
It returns how much the fuel for the trip costs.

```lean
#eval fuelCost 250 6.0 1.5 -- 22.500000
#eval fuelCost 120 7.5 2.0 -- 18.000000
```

## 3. Calculate the driving time

Define `travelHours`, a function with two parameters: the distance in kilometers, and the average speed in kilometers per hour (a `Float`).
It returns how many hours of driving the trip takes.

```lean
#eval travelHours 300 80.0 -- 3.750000
#eval travelHours 90 60.0  -- 1.500000
```

## 4. Count the refueling stops

You start with a full tank.
Whenever the tank runs empty, you stop and fill it up again.

Define `refuelStops`, a function with three parameters: the distance in kilometers, the size of the tank in liters (a `Float`), and the car's fuel use.
It returns how many times you need to stop for fuel, as a `Nat`.
When a full tank lasts exactly until the end of the trip, you do not need to stop.

```lean
#eval refuelStops 2500 50.0 5.0 -- 2
#eval refuelStops 800 50.0 5.0  -- 0
```
