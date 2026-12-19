Contributing
============

The [test workflow] exercises both installation modes on Linux, macOS,
Windows, and FreeBSD. It installs Snapshot and runs the example suite with an
explicit Arturo interpreter.

To run the example locally after installing Unitt and Snapshot, use these
commands from the repository root.

~~~~ sh
cd example
unitt --version
unitt --binary "$(command -v arturo)" --output failures
~~~~

[test workflow]: .github/workflows/test.yml
