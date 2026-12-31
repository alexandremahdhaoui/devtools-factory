# CLAUDE.md

Rules for the devtools workspace. The global rules of the user apply too.

## Start of a session

- Read `FOLLOWUP.md` at the workspace root first. `FOLLOWUP.md` holds the mission, the build order and every closed decision.
- Load the skill `forge-skills:meta` and the skill that it names for the task.
- Put the same rules in the first paragraph of the prompt of every subagent. Every subagent runs on model opus.

## Run forge by its pinned path

Run `~/workspaces/devtools/.forge/bin/forge`. `forge-factory sync` installs the version that `forge-factory.yaml` declares at that path. A forge older than v0.48.0 cannot read the `engines` entry in the `forge.yaml` of `rust-lsp-common` and fails with `type is required`.

```sh
~/workspaces/devtools/.forge/bin/forge config validate
~/workspaces/devtools/.forge/bin/forge test-all
~/workspaces/devtools/.forge/bin/forge test run unit
~/workspaces/devtools/.forge/bin/forge build
```

Run the commands inside one repository. A task is done when `forge test-all` passes in every touched repository and the user tried the result.

## Run the pipeline on the local machine

```sh
cd ~/workspaces/devtools
export PATH="$PWD/.forge/bin:$PATH"
forge-factory lock
forge-ci apply --config forge-ci.yaml --root .
```

`forge-factory lock` records the lock files that forge-ci tests. forge-ci starts `forge` and `forge-factory` by name. The line with `PATH` selects the pinned versions.

The pipeline runs `forge config validate` and `forge test-all` in every repository that `forge-ci.yaml` lists. The records stay in `.forge-ci/state`. Never add a git remote to `.forge-ci/state`, because the state engine pushes when a remote exists.

## Factory

- `devtools-factory/workspace/` holds the source of `forge-factory.yaml`, `forge-ci.yaml`, `CLAUDE.md` and `FOLLOWUP.md`. The workspace root holds copies. Change both in the same edit. The stage `factory` of `devtools-factory` refuses a difference in the two YAML files.
- `forge-factory sync` writes the root `Cargo.toml` and every `.envrc`. Never edit those files by hand.
- Every generator runs from a release of `forge-dev-codegen`, never from a local checkout. An address with a version, such as `forge://github.com/alexandremahdhaoui/forge-dev-codegen/cmd/hexagonal-rust@v0.63.0`, runs that release. An address without a version runs the release of forge that `forge-factory.yaml` declares.
- `forge-factory sync` reads local checkouts only. `forge clone` needs the GitHub remotes.
- Every Rust version sits under `dependencies.rust` in `forge-factory.yaml`. A crate writes `NAME.workspace = true`. Ask the user before you add a dependency.

## Crates

Each tool is one Rust crate at the root of its repository, and the test stage `layers` keeps the layers of the crate apart. The language server of a tool is a part of the same crate. The libraries `rust-lsp-common` and `rust-betterleaks` have no layers.

| Directory | Content | Can use |
|---|---|---|
| `src/util` | Pure functions for several layers | No layer |
| `src/types` | Plain data | `util` |
| `src/port` | Traits that an adapter implements | `types` and `util` |
| `src/controller` | Decisions, and the traits that a driver calls | `port`, `types` and `util` |
| `src/adapter` | Code that talks to one outside thing | `port`, `types` and `util` |
| `src/driver/cli` | Commands of the tool | The traits of the controllers, `types` and `util` |
| `src/driver/lsp` | Language server of the tool | The traits of the controllers, `types` and `util` |
| `src/config` | Loader of the parameters | No layer |
| `src/bin` | Main, which connects the layers | Every layer |

A person writes the YAML files, the controllers and the functions in `src/util`. Generators write the rest of `src`.

| File | Content |
|---|---|
| `controllers.yaml` | Settings, types, controllers with their ports and methods, and errors |
| `wiring.yaml` | Name of the program |
| `src/driver/cli/cli.yaml` | Commands and their arguments |
| `src/driver/lsp/lsp.yaml` | Files that the language server reads |
| `e2e/cases.yaml` | End to end cases |

- `controllers.yaml` names no command line and no protocol. A command in `cli.yaml` calls one method of a controller, such as `calls: Resource.get`.
- The stage `layers` runs the engine `layer-check`. The engine compiles four parts of the crate: the types alone, the controllers, the adapters and the drivers. Each part leaves out the layers that it must not know, so a wrong import is a compiler error.
- The stage `goldenpath` refuses the known ways around the stage `layers`.
- The generator `hexagonal-rust` writes the types, the ports, the adapters, the traits of the controllers, `src/lib.rs`, the `mod.rs` of each layer and main. The generator `configgen-gen` writes the config loader `src/config/zz_generated_config.rs`. The generator `cli-rust-clap` writes `src/driver/cli`, and `lsp-rust` writes `src/driver/lsp`. Run `forge build` after a change to a YAML file of the table.
- A dependency that only one layer uses carries `optional = true` in `Cargo.toml`. The feature of the layer lists the dependency, such as `dep:anyhow` in `layer-main`. A feature is a named switch in `Cargo.toml`.

## Code

- Write no comment. The stage `no-comment` refuses a comment in a Rust file.
- A test name is a full sentence.
- The name of a generated file starts with `zz_generated`, or the first line of the file says `DO NOT EDIT`. The one exception is `docs/schema.md`, which `forge-dev` writes without the name and without the line. Never edit a generated file by hand.
- A test that writes files uses a temporary home directory.

## Git

- Work on main. Commit after the gates pass. Push only after the user says so.
- Never run `checkout`, `switch`, `restore`, `stash`, `reset`, `revert`, `clean`, `rm`, `rebase` or `commit --amend`.
- Start a commit subject with one emoji: ⚠ breaking, ✨ feature, 🐛 fix, 🌱 chore, 📖 docs, 🧹 tests.
- Never name an assistant in a commit, a pull request or a file header.
- The factory is public. Write no email address, no secret, no name of a private repository or script and no fact about the machine or the private setup of a user into a file here.
