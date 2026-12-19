<h1 align="center"><i>setup-unitt</i></h1>

<p align="center">
    <i>Set up Unitt for Arturo tests in GitHub Actions.</i>
</p>

<p align="center">
    <a href="https://arturo-lang.io/"><img src="https://img.shields.io/badge/language-Arturo-000000?style=flat" alt="Language: Arturo" /></a>
    <a href="LICENSE"><img src="https://img.shields.io/github/license/RickBarretto/setup-unitt?style=flat" alt="MIT License" /></a>
</p>

**setup-unitt** is a reusable GitHub Action that installs a pinned
version of [Unitt] and makes the `unitt` command available to later workflow
steps.

> [!IMPORTANT]
> Replace `<action-ref>` with the commit or tag of setup-unitt you want to use.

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
- uses: RickBarretto/setup-unitt@<action-ref>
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

The native test migration in [Arturo PR #2907] is the intended integration.
Bundled mode can supply the test runner while the job's newly built Arturo
runs the native suite. The [example workflow](example/README.md) shows how
to wire those together.

[Arturo PR #2907]: https://github.com/arturo-lang/arturo/pull/2907


Documentation
-------------

 -  [Action inputs](docs/API.md)
 -  [Command line](docs/CLI.md)
 -  [Programmatic usage and reporting](docs/PROGRAMMATIC.md)
 -  [Example workflow](example/README.md)
 -  [Contributing](CONTRIBUTING.md)
 -  [Changelog](CHANGELOG.md)
