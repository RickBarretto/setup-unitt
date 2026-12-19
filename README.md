<h1 align="center"><i>❛Lights, <b>unitt</b>, Actions!❜</i></h1>

<p align="center">
    <i>Set up Unitt for Arturo tests in GitHub Actions.</i>
    <br><br><br>
    <img src="./docs/arturo-light-mode.png#gh-light-mode-only" alt="Arturo logo" width="20" />
    <img src="./docs/arturo-dark-mode.png#gh-dark-mode-only" alt="Arturo logo" width="20" />
    <br>
    <b>~ CODE IS ART ~</b>
    <br><br>
</p>

<p align="center">
    <a href="https://arturo-lang.io/"><img src="https://img.shields.io/badge/language-Arturo-000000?style=flat&amp;colorA=000000&amp;colorB=000000" alt="Language: Arturo" /></a>
    &nbsp;
    <a href="LICENSE"><img src="https://img.shields.io/github/license/RickBarretto/setup-unitt?style=flat&amp;colorA=000000&amp;colorB=000000" alt="MIT License" /></a>
    &nbsp;
    <a href="https://github.com/RickBarretto/setup-unitt/actions/workflows/test.yml"><img src="https://img.shields.io/github/actions/workflow/status/RickBarretto/setup-unitt/test.yml?style=flat&amp;colorA=000000&amp;colorB=000000" alt="CI status" /></a>
</p>

[Unitt] is Arturo's test runner. It discovers test specs written in Arturo,
runs their assertions, and reports failures. When a test fails, its exit
status lets GitHub Actions fail the job, so projects can catch regressions
before merging changes.

**setup-unitt** exists so Arturo projects can share the same CI setup. It
installs a pinned version of Unitt as a bundled executable or an Arturo
package, installs optional plugins, and puts `unitt` on `PATH` for later
steps. The same setup works after installing Arturo with [setup-arturo] or
building the interpreter in the job, so a change to Arturo itself can be
tested with the binary that change produced.

> [!IMPORTANT]
> The examples use `v0.1` for the initial Arturo CI integration. `v1`
> requires a successful Arturo CI integration and a tested Unitt bundle for
> [every native Arturo target](docs/API.md#native-bundle-coverage).

[At a glance](#at-a-glance) · [Installation](#installation) ·
[Quick start](#quick-start) · [Run tests](#run-tests) ·
[Write tests](#write-tests) · [Use from Arturo](#use-from-arturo) ·
[Documentation](#documentation)

[Unitt]: https://github.com/RickBarretto/unitt


At a glance
-----------

| Distribution | Installation                                                                                   | Arturo dependency                                                          |
| ------------ | ---------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------- |
| `bundled`    | Download the matching Unitt release archive and keep its worker sources beside the executable. | Arturo runs the test files and installs any requested plugins.             |
| `script`     | Install the pinned Unitt package through Arturo and expose its launcher.                       | Arturo installs and runs Unitt, installs plugins, and runs the test files. |


Installation
------------

Set up Arturo with [setup-arturo] or put an interpreter built by an earlier
step on `PATH`. Choose an exact Unitt version. For bundled mode, the release
must provide an archive for the test runner's OS and architecture.

[setup-arturo]: https://github.com/arturo-lang/setup-arturo


Quick start
-----------

~~~~ yaml
- uses: arturo-lang/setup-arturo@v2
  with:
    token: ${{ github.token }}
- uses: RickBarretto/setup-unitt@v0.1
  with:
    version: '4.0.1'
    distribution: script
- run: unitt --output failures
~~~~


Run tests
---------

Run `unitt` from the project root. It discovers `*.spec.art` files in
`specs` by default. Use `--binary` to run tests with a specific Arturo
executable.


Write tests
-----------

For suites that use plugins, list each package and its version in the
action's `plugins` input. List the installed module names in Unitt's
`config.art` so each test worker loads them.


Use from Arturo
---------------

[Example workflow](example/README.md)


Documentation
-------------

 -  [Action inputs](docs/API.md)
 -  [Command line](docs/CLI.md)
 -  [Programmatic usage and reporting](docs/PROGRAMMATIC.md)
 -  [Example workflow](example/README.md)
 -  [Contributing](CONTRIBUTING.md)
 -  [Changelog](CHANGELOG.md)
