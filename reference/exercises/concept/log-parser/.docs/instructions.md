# Instructions

You are helping a team make sense of the log files of their servers.
Each log line starts with a level, then a colon, then a message:

```text
ERROR: disk full 28
```

Every line has at least one colon, but the log is messy: there may be extra spaces, and levels may be written in any case.

## 1. Read the level

Define `level`, a function that takes a log line.
It returns the text before the first colon, without spaces around it, in upper case.

```lean
#eval level "ERROR: disk full 28" -- "ERROR"
#eval level "  warning : low memory" -- "WARNING"
```

## 2. Read the message

Define `message`, a function that takes a log line.
It returns the text after the first colon, without spaces around it.
The message itself may contain colons.

```lean
#eval message "ERROR: disk full 28"      -- "disk full 28"
#eval message "info:  started at 12:30 " -- "started at 12:30"
```

## 3. Read the error code

Some messages end with an error code: a number, after a space.

Define `errorCode`, a function that takes a log line.
It returns the error code of the line's message, or `none` if the message does not end with a number.

```lean
#eval errorCode "ERROR: disk full 28" -- some 28
#eval errorCode "INFO: all good"      -- none
```

## 4. Rewrite the line

The team is moving to a new log format, in which the message comes first, followed by the level in lower case between parentheses.

Define `reformat`, a function that takes a log line.
It returns the line in the new format.

```lean
#eval reformat "ERROR: disk full 28"     -- "disk full 28 (error)"
#eval reformat " Warning :low memory  "  -- "low memory (warning)"
```

## 5. Hide the numbers

Before a log is shared outside the team, every digit in it must be replaced by `#`.

Define `hideNumbers`, a function that takes a log line.
It returns the line with every digit replaced by `#`.

```lean
#eval hideNumbers "ERROR: disk full 28" -- "ERROR: disk full ##"
#eval hideNumbers "INFO: all good"      -- "INFO: all good"
```
