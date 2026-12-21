# Hints

## General

- [Maps and Sets][maps] in the Lean reference lists the functions of tree maps and tree sets.
- A tree map is sorted by its keys, never by its values.

## 1. Record a stone

- `insert` replaces the value of a key that is already in the map, without a warning.

## 2. Write out the route

- The introduction shows which functions go through a tree map in the order of its keys.

## 3. Find the last stone

- The runner's distance is rarely a key of the map, so an ordinary lookup finds nothing.
- Two of the functions in the introduction's table look for a key below a value, and only one of them accepts the value itself.

## 4. Find the longest stretch

- Neighboring stones are neighbors in the sorted keys.

## 5. List the names

- A set drops repeats, and a tree set also sorts what is left.

[maps]: https://lean-lang.org/doc/reference/latest/Basic-Types/Maps-and-Sets/
