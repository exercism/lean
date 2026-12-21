# Introduction

`Bool` is the type of truth values.
It has exactly two values, `true` and `false`.

A function that answers a yes-or-no question returns a `Bool`.

```lean
def doorIsOpen : Bool := true

#eval doorIsOpen -- true
```

## Boolean operators

The operators on `Bool` are those of most programming languages.

| operator | meaning                                         | example                   |
| -------- | ----------------------------------------------- | ------------------------- |
| `&&`     | and: `true` when both sides are `true`          | `true && false -- false`  |
| `\|\|`   | or: `true` when at least one side is `true`     | `true \|\| false -- true` |
| `!`      | not: `true` becomes `false`, and the other way  | `!true -- false`          |
| `^^`     | xor: `true` when exactly one side is `true`     | `true ^^ true -- false`   |
| `==`     | equal: `true` when both sides are the same      | `true == false -- false`  |
| `!=`     | not equal: `true` when the sides differ         | `true != false -- true`   |

```lean
#eval true && true   -- true
#eval false || false -- false
#eval !false         -- true
#eval true ^^ false  -- true
#eval true == true   -- true
```

Operators combine into larger conditions.
`!` binds tightest, then `&&`, then `||`, so use parentheses when you mean something else.

```lean
def canEnter (hasTicket isMember isBanned : Bool) : Bool :=
  (hasTicket || isMember) && !isBanned

#eval canEnter true false false -- true
#eval canEnter false true true  -- false
```
