# Introduction

Some functions are called with the same value for one parameter almost every time.
A parameter with a default value spares the caller from repeating it, and a named argument makes a call say what its values mean.
Python has both under the same names.

## Default values

A parameter can have a default value.
Write it after the parameter's type, with `:=`.

```lean
def scoreWithBonus (points : Nat) (bonus : Nat := 1) : Nat :=
  points + bonus

#eval scoreWithBonus 5   -- 6
#eval scoreWithBonus 5 3 -- 8
```

When you leave out an argument that has a default value, Lean uses the default.
Here, `scoreWithBonus 5` is the same as `scoreWithBonus 5 1`.

A parameter with a default needs parentheses of its own: `(points bonus : Nat := 1)` would give the default to both.

Arguments are still passed in order.
So with positional arguments, you can only leave out defaulted arguments at the end of a call.

```lean
def boxVolume (length : Nat) (width : Nat := 10) (height : Nat := 10) : Nat :=
  length * width * height

#eval boxVolume 2     -- 200
#eval boxVolume 2 5   -- 100
#eval boxVolume 2 5 3 -- 30
```

## Named arguments

You can also pass an argument by the name of its parameter, written `(name := value)`.

```lean
#eval boxVolume 2 (height := 3) -- 60
```

This call keeps the default `width`, but sets `height`.
With positional arguments alone, there would be no way to skip `width`.

Named arguments can be given in any order, and can be mixed with positional ones.

```lean
#eval boxVolume (height := 3) (length := 2) -- 60
```

Named arguments also make a call easier to read, because they say what each value means.
`boxVolume 2 5 3` leaves the reader to guess which number is the height.
