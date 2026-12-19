Command line
============

Run these commands in a workflow step after setup. The command uses Arturo
from `PATH` by default.

~~~~ sh
unitt --version
unitt --output failures
unitt --binary /path/to/build/arturo --output failures
~~~~

For plugin-enabled suites, add `plugins: ["snapshot"]` to `config.art`
after requesting the corresponding package in the action's `plugins` input.
See the [Unitt configuration guide] for how workers load plugins.

`GITHUB_PATH` applies to subsequent steps in the GitHub Actions runner
environment. For a FreeBSD guest, start the VM with workspace synchronization,
make Arturo available in the guest, and set `freebsd: 'true'` on setup-unitt.
Keep the same `plugins` input, such as `snapshot@1.0.0`. The Linux host
downloads the plugin metadata and sources, including registry dependencies.
In later `freebsd {0}` steps, prepend the action's `bin-dir` output and
`$HOME/.arturo/packages/bin` to `PATH`.

[Unitt configuration guide]: https://github.com/RickBarretto/unitt/blob/v4.0.1/docs/CONFIGURATION.md
