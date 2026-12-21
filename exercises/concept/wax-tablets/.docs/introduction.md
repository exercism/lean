# Introduction

Everything that a program holds in its values is gone when the program ends.
To keep something for the next run, or to read what another program left behind, a program uses **files**.

Reading and writing files reaches outside the program, so Lean's functions for files are `IO` actions.
Most of them are in the namespace `IO.FS`, which is short for "file system".
Because the outside world may not be as the program expects, many of these actions can fail: the file may not be there.

## Paths

A **path** says where a file or a directory is, such as `journal/day1.txt`: the file `day1.txt`, in the directory `journal`.
Its type is `System.FilePath`.
A string literal can stand wherever a path is expected, and the operator `/` joins a directory and a name into a longer path.

```lean
def notes : System.FilePath := "journal" / "day1.txt"

#eval notes.toString -- "journal/day1.txt"
```

Why not simply join strings with `++`?
Different systems separate the parts of a path differently, and `/` on paths uses the right separator for the system that the program runs on.

A path can be taken apart again.

```lean
#eval notes.fileName  -- some "day1.txt"
#eval notes.fileStem  -- some "day1"
#eval notes.extension -- some "txt"
#eval notes.parent    -- some (FilePath.mk "journal")
```

These four return an `Option`, because not every path has the part in question.

~~~~exercism/note
The functions above only look at the text of the path.
They do not touch the disk, and they do not check whether the file exists.
A path is an address, and writing an address down does not build a house there.
~~~~

## Writing and reading

`IO.FS.writeFile` writes a string to a file.
It creates the file if there is none.
If there is one, it replaces everything that was in it.

`IO.FS.readFile` returns the whole content of a file as one string.
`IO.FS.lines` returns the lines of a file as an array, without the newline at the end of each, which is usually what you want.

The directory of a file has to exist before the file is written.
`IO.FS.createDirAll` creates a directory, together with the directories above it that are missing, and does nothing if the directory is already there.

```lean
def firstDay : IO (Array String) := do
  IO.FS.createDirAll "journal"
  IO.FS.writeFile notes "left Saltmere\ncrossed the Wend\n"
  IO.FS.lines notes

#eval firstDay -- #["left Saltmere", "crossed the Wend"]
```

In the string, `\n` ends a line.
A text file is one long string in which some of the characters are newlines.

## Adding to a file

`writeFile` starts the file again from nothing, which is wrong for a journal: yesterday's entry would be lost.
To add to a file, open it in the mode `.append`.

`IO.FS.withFile` does three things in order.

1. It opens the file in the mode that you give.
2. It passes a **handle** to your function: a value that stands for the open file.
3. It closes the file when your function is done, even if the function throws an error.

`putStrLn` writes a line through the handle.

```lean
def addLine (line : String) : IO Unit :=
  IO.FS.withFile notes .append fun handle =>
    handle.putStrLn line
```

In the mode `.append`, a file that does not exist yet is created, and everything that is written goes after what is already there.
The other modes are `.read` and `.write`.
A handle that is open for reading has `getLine`, like the standard input.

## Missing files

`pathExists` tells whether a path leads to anything, and `isDir` whether it leads to a directory.

```lean
def hasNotes : IO Bool :=
  notes.pathExists
```

Reading a file that does not exist throws an `IO` error.
It is handled with `try … catch`, like any other error of an action.

```lean
def readOrEmpty (path : System.FilePath) : IO String := do
  try
    IO.FS.readFile path
  catch _ =>
    return ""
```

Both ways work for a file that may be missing: ask first with `pathExists`, or try and catch the error.

## Directories

`readDir` returns the entries of a directory as an array.
Each entry has a `fileName`, which is a `String`, and a `path`, which includes the directory.

```lean
def fileNames (dir : System.FilePath) : IO (List String) := do
  let mut names := []
  for entry in ← dir.readDir do
    names := entry.fileName :: names
  return names
```

~~~~exercism/caution
The entries come in no particular order, and the order can differ from one system to the next.
Sort the names if the order matters.
~~~~

`IO.FS.removeFile` deletes a file, and throws an error when there is none.

## Trying things out

Experiments with files leave files behind.
`IO.FS.withTempDir` avoids that: it creates a new, empty directory, passes its path to your function, and removes the directory with everything in it afterwards.

```lean
#eval IO.FS.withTempDir fun dir => do
  IO.FS.writeFile (dir / "a.txt") "one\ntwo\n"
  IO.FS.withFile (dir / "a.txt") .append fun handle =>
    handle.putStrLn "three"
  IO.FS.lines (dir / "a.txt")
-- #["one", "two", "three"]
```

The file is written with two lines, a third line is appended, and all three are read back.
When the `#eval` is done, the directory is gone again.
