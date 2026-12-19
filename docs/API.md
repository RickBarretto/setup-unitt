Action inputs
=============

The composite action accepts the following workflow inputs.

| Input          | Value                                | Behavior                                                                                                    |
| -------------- | ------------------------------------ | ----------------------------------------------------------------------------------------------------------- |
| `version`      | Exact Unitt version, such as `4.0.1` | Required. Resolves the corresponding release tag in bundled mode or package version in script mode.         |
| `distribution` | `bundled` or `script`                | Defaults to `bundled`.                                                                                      |
| `plugins`      | One `package@version` per line       | Optional. Installs each pinned package with Arturo.                                                         |
| `freebsd`      | `true` or `false`                    | Defaults to `false`. Set to `true` for an existing VM Actions FreeBSD guest with workspace synchronization. |

Bundled mode follows the [Unitt release layout], produced using
[arturo-lang/bundler]. It selects an archive by OS and architecture and keeps
`unitt-runtime` next to the executable. Setup fails if the requested archive
is unavailable. Script mode uses `arturo -p install unitt <version>`.

On native runners, both modes publish the Unitt launcher directory through
`GITHUB_PATH`. When plugins are installed, their package launcher directory is
also exposed to later steps. The action verifies the installed Unitt version
before reporting success. The `bin-dir` output identifies the launcher
directory on all platforms. Inside a FreeBSD guest, add that directory to the
guest's `PATH` before running tests.

[Unitt release layout]: https://github.com/RickBarretto/unitt/blob/v4.0.1/docs/CLI.md
[arturo-lang/bundler]: https://github.com/arturo-lang/bundler
