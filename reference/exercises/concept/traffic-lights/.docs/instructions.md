# Instructions

The town council has bought a new traffic light, and you are writing its software.
The light shows red, yellow or green.

## 1. Define the colours

Define a type `Light`, with the constructors `red`, `yellow` and `green`.
The tests show values of the type and compare them with `==`, so the type needs `deriving Repr, BEq`.
Name it exactly `Light`, and define it above the functions that use it: a misspelled or misplaced type gives a confusing error rather than an unknown name.

```lean
#eval Light.red                -- TrafficLights.Light.red
#eval Light.green == Light.red -- false
```

## 2. Change the light

The light changes from green to yellow, from yellow to red, and from red back to green.

Define `next`, a function that takes a colour.
It returns the colour that comes after it.

```lean
#eval next Light.green -- TrafficLights.Light.yellow
#eval next Light.red   -- TrafficLights.Light.green
```

## 3. Decide who can go

Cars can only go when the light is green.
Emergency vehicles can go whatever the colour of the light.

Define `canGo`, a function with two parameters: a colour, and whether the vehicle is an emergency vehicle.
It returns whether the vehicle can go.

```lean
#eval canGo Light.green false -- true
#eval canGo Light.red false   -- false
#eval canGo Light.red true    -- true
```

## 4. Time each colour

Each colour stays on for a number of seconds:

| colour | normally | in rush hour |
| ------ | -------- | ------------ |
| red    | `30`     | `20`         |
| yellow | `5`      | `5`          |
| green  | `45`     | `60`         |

Define `duration`, a function with two parameters: a colour, and whether it is rush hour.
It returns how many seconds the colour stays on.

```lean
#eval duration Light.green false -- 45
#eval duration Light.green true  -- 60
```

## 5. Time a full cycle

A full cycle shows each colour once.

Define `cycleTime`, a function that takes whether it is rush hour.
It returns how many seconds a full cycle takes.

```lean
#eval cycleTime false -- 80
#eval cycleTime true  -- 85
```
