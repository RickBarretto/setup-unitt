Arturo native tests example
===========================

Add these steps after building Arturo and placing its directory on `PATH`.
This proposed workflow uses the bundled Unitt runner, installs Snapshot
with Arturo, and points the worker at the freshly built interpreter.

~~~~ yaml
- name: Set up Unitt
  uses: RickBarretto/setup-unitt@<action-ref>
  with:
    version: '4.0.1'
    distribution: bundled
    plugins: |
      snapshot@1.0.0

- name: Run native tests
  working-directory: arturo
  env:
    UNITT_SNAPSHOT_DIR: tests/unitt
  run: unitt --binary "${{ env.ARTURO_BINARY }}" --output failures
~~~~

Set `ARTURO_BINARY` to the absolute path of the Arturo executable built by
the job. Set the working directory to the Arturo checkout and keep Snapshot
enabled in that checkout's `config.art`.

[Arturo PR #2907](https://github.com/arturo-lang/arturo/pull/2907) tracks the
native test migration.
