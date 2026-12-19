Arturo native tests example
===========================

Add these steps after building Arturo and placing its directory on `PATH`.
This workflow uses the bundled Unitt runner, installs Snapshot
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
the job. Set the working directory to the Arturo checkout. The bytecode specs
in PR #2907 import Snapshot directly. The example in this directory loads the
same plugin through `config.art`.

[Arturo PR #2907] tracks the
native test migration.

For a FreeBSD job, give the setup step the ID `unitt` and set
`freebsd: 'true'`. Run the native tests inside the same VM with
`shell: freebsd {0}`, after exporting the guest launcher paths.

~~~~ yaml
- name: Run native tests in FreeBSD
  shell: freebsd {0}
  run: |
    set -eu
    export PATH="${{ steps.unitt.outputs.bin-dir }}:$HOME/.arturo/packages/bin:$PATH"
    export UNITT_SNAPSHOT_DIR=tests/unitt
    cd arturo
    unitt --binary "$(command -v arturo)" --output failures
~~~~

[Arturo PR #2907]: https://github.com/arturo-lang/arturo/pull/2907
