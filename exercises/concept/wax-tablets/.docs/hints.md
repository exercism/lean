# Hints

## General

- [Files, File Handles, and Streams][files] in the Lean reference lists the functions for files and paths.
- A function that returns an array where you need a list is no obstacle: `toList` converts one, and a `for` loop goes over either.

## 1. Find a tablet

- `/` joins a path and a string, and the result is a path.

## 2. Read the attempts

- Reading a file that does not exist throws an error, so the function has to find out first, or handle the error.

## 3. Record an attempt

- `IO.FS.writeFile` replaces what is in a file.
- The introduction shows a way to open a file that keeps its content.

## 4. List the visitors

- An entry of a directory has a path, and a path can be asked for its extension and for its name without it.
- Both answers are an `Option`, because a path may have neither.

## 5. Wipe a tablet

- The tablet has to be read before it is removed.
- The error for a missing file has a message of its own, which is not the one that this task asks for.

[files]: https://lean-lang.org/doc/reference/latest/IO/Files___-File-Handles___-and-Streams/
