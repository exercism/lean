# Instructions

You are writing the software for a universal remote.
It controls TVs and speakers, and should be easy to extend to other devices later.

Every device must provide two things: a label to show on the remote's screen, and how many watts it uses right now.

```lean
class Device (α : Type) where
  label : α → String
  powerUsage : α → Nat

structure TV where
  brand : String
  inches : Nat
  on : Bool

structure Speaker where
  room : String
  volume : Nat
```

Some examples below use these speakers:

```lean
def kitchen : Speaker := { room := "Kitchen", volume := 25 }
def hall : Speaker := { room := "Hall", volume := 90 }
```

## 1. Control a TV

Define an instance of `Device` for `TV`.

- The label is the brand followed by `" TV"`.
- A TV that is on uses `2` watts per inch of screen, and a TV that is off uses `1` watt.

```lean
#eval Device.label ({ brand := "Sola", inches := 50, on := true } : TV)       -- "Sola TV"
#eval Device.powerUsage ({ brand := "Sola", inches := 50, on := true } : TV)  -- 100
#eval Device.powerUsage ({ brand := "Sola", inches := 50, on := false } : TV) -- 1
```

## 2. Control a speaker

Define an instance of `Device` for `Speaker`.

- The label is the room followed by `" speaker"`.
- A speaker uses `5` watts, plus `1` watt for every full `10` steps of volume.

```lean
#eval Device.label kitchen      -- "Kitchen speaker"
#eval Device.powerUsage kitchen -- 7
```

## 3. Add up the power

Define `totalPower`, a function that takes a list of devices of any one type with a `Device` instance.
It returns how many watts they use together.

```lean
#eval totalPower [kitchen, { room := "Hall", volume := 0 }] -- 12
#eval totalPower ([] : List TV)                             -- 0
```

## 4. Show a status line

Define `statusLine`, a function that takes a device of any type with a `Device` instance.
It returns its label, a colon, a space, and its power usage followed by `" W"`.

```lean
#eval statusLine ({ brand := "Sola", inches := 50, on := true } : TV) -- "Sola TV: 100 W"
#eval statusLine hall                                                 -- "Hall speaker: 14 W"
```

## 5. Find the device that uses the most power

Define `mostPower`, a function that takes a list of devices of any one type with a `Device` instance.
It returns the label of the device that uses the most power, or `none` if the list is empty.
If several devices use the same, highest amount of power, it returns the first of them.

```lean
#eval mostPower [kitchen, hall]     -- some "Hall speaker"
#eval mostPower ([] : List Speaker) -- none
```
