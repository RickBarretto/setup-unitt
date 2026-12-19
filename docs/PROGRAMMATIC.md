Programmatic usage and reporting
================================

Use script mode when your Arturo code imports the Unitt package directly.
Pass the installed plugin's import name in `.plugins:` to load it in each
worker.

~~~~ arturo
import "unitt"!

report: unitt\run.plugins:["snapshot"] ["specs/html.spec.art"]
print unitt\render.output:"full" 'terminal report
~~~~

Read `report\exitCode` for the run result. The bundled executable includes
the worker sources needed by its CLI. Use the script distribution to make
the Unitt package importable through Arturo's package manager.
