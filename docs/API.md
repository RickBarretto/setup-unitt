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

With `freebsd: 'true'`, the action uses Arturo on the Linux host to download
the pinned plugins and resolve their registry dependencies in a temporary
package home. Script mode also stages the pinned Unitt package there. The
guest receives the package metadata and source through the synchronized
workspace. Setup copies them into `~/.arturo/packages/specs` and
`~/.arturo/packages/cache` and creates guest-local package launchers. In
bundled mode the guest still downloads the Unitt release archive.

Native bundle coverage
----------------------

`v1` requires published Unitt bundles and a passing bundled workflow on
every native OS and architecture supported by [setup-arturo].

| Target | AMD64 bundle | ARM64 bundle |
| ------ | ------------ | ------------ |
| Linux | Published | Published |
| macOS | Published | Published |
| Windows | Published | Pending upstream |
| FreeBSD | Published | Pending upstream |

The published entries refer to [Unitt v4.0.1]. Add Windows ARM64 and FreeBSD
ARM64 to the bundled CI matrix when an upstream release includes those assets.

[Unitt release layout]: https://github.com/RickBarretto/unitt/blob/v4.0.1/docs/CLI.md
[arturo-lang/bundler]: https://github.com/arturo-lang/bundler
[setup-arturo]: https://github.com/arturo-lang/setup-arturo#supported-platforms
[Unitt v4.0.1]: https://github.com/RickBarretto/unitt/releases/tag/v4.0.1
