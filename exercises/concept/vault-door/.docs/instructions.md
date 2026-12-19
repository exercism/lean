# Instructions

Behind the guardian is the door of the inner vault: a slab of black stone with ten brass studs, numbered `0` to `9`.
It opens with a four-digit code, and its rules are engraved beside it; the last one says that three wrong codes lock it for good.
Before anyone touches a stud, you write the rules out as a program, and try them where nothing can go wrong.

## 1. Check a code

Define `checkCode`, an action with two parameters:

1. the secret code,
2. the code that was entered.

It throws an error with the message `"wrong code"` if the codes differ, and does nothing otherwise.

```lean
#eval checkCode "1234" "1234"
#eval try checkCode "1234" "9999" catch e => IO.println e -- wrong code
```

## 2. Open the vault

Define `openVault`, an action with the same two parameters as `checkCode`.
It returns `"vault open"` if the code is right.
If checking the code throws an error, it returns `"access denied: "` followed by the error message.

```lean
#eval openVault "1234" "1234" -- "vault open"
#eval openVault "1234" "9999" -- "access denied: wrong code"
```

## 3. Try several codes

Define `attempt`, an action with two parameters:

1. the secret code,
2. a list of codes to try, in order.

For each code, it prints `Trying <code>` and checks the code.
It returns `true` as soon as a code is right.
After the third wrong code, it throws an error with the message `"vault locked"`.
If the codes run out before that, it returns `false`.

Whatever happens, at the very end, it prints `Door closed`.

```lean
#eval attempt "1234" ["1111", "1234"]
-- Trying 1111
-- Trying 1234
-- Door closed
-- true
#eval try attempt "1234" ["1", "2", "3", "1234"] catch e => do IO.println e; return false
-- Trying 1
-- Trying 2
-- Trying 3
-- Door closed
-- vault locked
-- false
```

## 4. Validate a code

Define `validateCode`, a pure function that takes the text entered on the studs.
It returns the text without spaces around it if that is exactly four digits, or the error `"a code has four digits"`.

```lean
#eval validateCode " 1234 " -- Except.ok "1234"
#eval validateCode "12a4"   -- Except.error "a code has four digits"
```

## 5. Use the studs

Define `enterCode`, an action that takes the secret code.
It reads a line from the standard input and validates it with `validateCode`, throwing the validation error if there is one.
Then it returns the result of `openVault` for that code.

| You enter | `enterCode "1234"`                          |
| --------- | ------------------------------------------- |
| `1234`    | returns `"vault open"`                      |
| `9999`    | returns `"access denied: wrong code"`       |
| `12`      | throws the error `"a code has four digits"` |
