# devtools-factory

devtools-factory owns the workspace files of the devtools workspace. The directory `workspace/` lists every member repository and every shared version once.

| Repository | Content |
|---|---|
| `vib` | Setup tool for shell and editor with its language server |
| `rust-lsp-common` | Shared base for language servers over YAML files |
| `rust-betterleaks` | Search for passwords and keys in the commits of a Git repository |
| `forge-ls` | Language server for forge files |
| `devtools-state` | Reserved for pipeline records. The local pipeline does not write here |

The generators and the test runners come from the releases of [forge-dev-codegen](https://github.com/alexandremahdhaoui/forge-dev-codegen).

## Create the workspace

You need Linux, Git, a C compiler and Go 1.26.5 or newer. Install forge-factory first, and check that `$(go env GOPATH)/bin` is in your `PATH`.

```sh
go install github.com/alexandremahdhaoui/forge-factory/cmd/forge-factory@latest
```

Then create the workspace from nothing:

```sh
forge-factory bootstrap git@github.com:alexandremahdhaoui/devtools-factory.git ~/workspaces/devtools
```

forge-factory also installs the versions of Go, Rust and forge that the workspace uses into `~/workspaces/devtools/.forge/bin`.

forge-factory reads every repository over SSH and needs an SSH key that GitHub knows. This command makes Git use HTTPS instead:

```sh
git config --global url."https://github.com/".insteadOf "git@github.com:"
```

## Build a repository

```sh
cd ~/workspaces/devtools/vib
../.forge/bin/forge build
```
