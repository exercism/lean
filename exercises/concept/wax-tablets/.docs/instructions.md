# Instructions

In a niche beside the vault door stands a rack of wax tablets, and the door writes on them itself, with a stylus on a brass arm.
It keeps one tablet for every visitor who has tried a code, and adds a line for every attempt.
One tablet is in a hand that you know: Ilva stood here, and needed two attempts.

Before the door writes a tablet about you, you want to know how the rack works.
The rack is a directory, and every tablet is a file in it.
The name of the file is the name of the visitor in lower case, with the extension `txt`.
Every line of a tablet is one code that the visitor tried, and the codes are in the order of the attempts.

The examples use `IO.FS.withTempDir`, so that each of them starts with an empty rack.

## 1. Find a tablet

Define `tabletPath`, a function with two parameters:

1. the path of the rack,
2. the name of a visitor.

It returns the path of that visitor's tablet.

```lean
#eval tabletPath "rack" "Ilva"              -- FilePath.mk "rack/ilva.txt"
#eval tabletPath ("vault" / "rack") "varro" -- FilePath.mk "vault/rack/varro.txt"
```

## 2. Read the attempts

Define `attempts`, a function with two parameters:

1. the path of the rack,
2. the name of a visitor.

It returns an `IO` action that returns the codes on that visitor's tablet, in order.
A visitor without a tablet has made no attempts.

```lean
#eval IO.FS.withTempDir fun rack => do
  IO.FS.writeFile (rack / "ilva.txt") "1618\n2718\n"
  attempts rack "Ilva"
-- ["1618", "2718"]
#eval IO.FS.withTempDir fun rack => do
  attempts rack "Varro"
-- []
```

## 3. Record an attempt

Define `record`, a function with three parameters:

1. the path of the rack,
2. the name of a visitor,
3. a code.

It returns an `IO` action that writes the code on a new line at the end of that visitor's tablet.
A visitor without a tablet gets a new one.

```lean
#eval IO.FS.withTempDir fun rack => do
  record rack "Ilva" "1618"
  record rack "Ilva" "2718"
  attempts rack "Ilva"
-- ["1618", "2718"]
#eval IO.FS.withTempDir fun rack => do
  record rack "Varro" "0000"
  IO.FS.readFile (rack / "varro.txt")
-- "0000\n"
```

## 4. List the visitors

Define `visitors`, a function that takes the path of the rack.
It returns an `IO` action that returns the names on the tablets, as the rack has them: in lower case, and without the extension.
The names may be in any order.
The rack may hold other things, and only a file with the extension `txt` is a tablet.

```lean
#eval IO.FS.withTempDir fun rack => do
  record rack "Ilva" "1618"
  IO.FS.writeFile (rack / "rules.md") "three wrong codes lock the door"
  visitors rack
-- ["ilva"]
#eval IO.FS.withTempDir fun rack => do
  visitors rack
-- []
```

## 5. Wipe a tablet

Sefa has found the lever that smooths a tablet over.
Define `wipe`, a function with two parameters:

1. the path of the rack,
2. the name of a visitor.

It returns an `IO` action that removes that visitor's tablet from the rack, and returns the number of codes that were on it.
For a visitor without a tablet, the action throws an `IO.userError` with the message `"no tablet for <visitor>"`, with the name as it was given.

```lean
#eval IO.FS.withTempDir fun rack => do
  record rack "Ilva" "1618"
  record rack "Ilva" "2718"
  wipe rack "Ilva"
-- 2
#eval IO.FS.withTempDir fun rack => do
  record rack "Ilva" "1618"
  let _ ← wipe rack "Ilva"
  attempts rack "Ilva"
-- []
```
