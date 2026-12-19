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
environment. If the workflow runs the tests inside a separate VM or container,
install Unitt there and expose its launcher directory inside that environment.

[Unitt configuration guide]: https://github.com/RickBarretto/unitt/blob/v4.0.1/docs/CONFIGURATION.md
