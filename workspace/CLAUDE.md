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
PATH="$PWD/.forge/bin:$PATH" forge-ci apply --config forge-ci.yaml --root .
```

forge-ci starts `forge` and `forge-factory` by name. The `PATH` prefix selects the pinned versions.

The pipeline runs `forge config validate` and `forge test-all` in four repositories. The records stay in `.forge-ci/state`. Never add a git remote to `.forge-ci/state`, because the state engine pushes when a remote exists.

## Factory

- `devtools-factory/workspace/` holds the source of `forge-factory.yaml`, `forge-ci.yaml`, `CLAUDE.md` and `FOLLOWUP.md`. The workspace root holds copies. Change both in the same edit. The stage `factory` of `devtools-factory` refuses a difference in the two YAML files.
- `forge-factory sync` writes the root `Cargo.toml`, the root `go.work` and every `.envrc`. Never edit those files by hand.
- `go.work` lists `forge-dev-codegen`. A generator address that starts with `forge://github.com/alexandremahdhaoui/forge-dev-codegen/` runs the code of the local checkout for that reason.
- Run `forge-factory sync` with `.forge/bin/forge-factory`. The older version v0.50.10 deletes the requirements in `go.mod` of `forge-dev-codegen`.
- `go.work` does not list `vib`. Set `GOWORK=off` for every go command in `vib` until the Rust version replaces the Go code.
- `forge-factory sync` reads local checkouts only. `forge clone` needs the GitHub remotes.
- Every Rust version sits under `dependencies.rust` in `forge-factory.yaml`. A crate writes `NAME.workspace = true`. Ask the user before you add a dependency.

## Crates

Each tool is one Rust crate at the root of its repository, and the test stage `layers` keeps the layers of the crate apart. The language server of a tool is a part of the same crate. The library `rust-lsp-common` has no layers.

| Directory | Content | Can use |
|---|---|---|
| `src/types` | Plain data | No other layer |
| `src/port` | Traits that an adapter implements | `types` |
| `src/controller` | Decisions, and the traits that a driver calls | `port` and `types` |
| `src/adapter` | Code that talks to one outside thing | `port` and `types` |
| `src/driver` | Code that takes the input | The traits of the controllers and `types` |
| `src/config` | Loader of the parameters | No layer |
| `src/bin` | Main, which connects the layers | Every layer |

- The stage `layers` runs the engine `layer-check`. The engine compiles four parts of the crate: the types alone, the controllers, the adapters and the drivers. Each part leaves out the layers that it must not know, so a wrong import is a compiler error.
- The stage `goldenpath` refuses the known ways around the stage `layers`.
- The generator `hexagonal-rust` writes `src/lib.rs`, the `mod.rs` of each layer, `src/config/mod.rs` and main. The generator `configgen-gen` writes the config loader `src/config/zz_generated_config.rs`. Both generators run from `forge-dev.yaml` and `wiring.yaml` at the root of the repository. Run `forge build` after a change to one of the two files.
- A dependency that only one layer uses carries `optional = true` in `Cargo.toml`. The feature of the layer lists the dependency, such as `dep:anyhow` in `layer-main`. A feature is a named switch in `Cargo.toml`.

## Code

- Write no comment. The stage `no-comment` refuses a comment in a Rust file. The Go code of vib v1 keeps its comments until the Rust version replaces it.
- A test name is a full sentence.
- The name of a generated file starts with `zz_generated`, or the first line of the file says `DO NOT EDIT`. The one exception is `docs/schema.md`, which `forge-dev` writes without the name and without the line. Never edit a generated file by hand.
- A test that writes files uses a temporary home directory.

## Git

- Work on main. Commit after the gates pass. Push only after the user says so.
- Never run `checkout`, `switch`, `restore`, `stash`, `reset`, `revert`, `clean`, `rm`, `rebase` or `commit --amend`.
- Start a commit subject with one emoji: ⚠ breaking, ✨ feature, 🐛 fix, 🌱 chore, 📖 docs, 🧹 tests.
- Never name an assistant in a commit, a pull request or a file header.
- The factory is public. Write no email address, no secret, no name of a private repository or script and no fact about the machine or the private setup of a user into a file here.
