# devtools-factory

devtools-factory owns the workspace files of the devtools workspace. The directory `workspace/` lists every member repository and every shared version once.

| Repository | Content |
|---|---|
| `vib` | Setup tool for shell and editor with its language server |
| `rust-lsp-common` | Shared base for language servers over YAML files |
| `cvgen` | CV generator with its language server |
| `devtools-state` | Reserved for pipeline records. The local pipeline does not write here |
| `forge-dev-codegen` | Source of the generators and the test runners |

Create the workspace from nothing:

```sh
forge clone git@github.com:alexandremahdhaoui/devtools-factory.git ~/workspaces/devtools
```
