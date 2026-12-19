Contributing
============

Exercise both installation modes in GitHub Actions when implementing the
action. Use published versions and an archive that matches the runner.
Run these commands in a step after setup from an Arturo project with specs.

~~~~ sh
unitt --version
unitt --output failures
~~~~

Check that the version matches the requested pin and that a spec can import
an installed plugin. On Windows, exercise the command from PowerShell. For
the Arturo integration, run the bundled CLI with `--binary` pointed at the
Arturo executable built by the job. Check that an unavailable version or
archive fails the setup step.
