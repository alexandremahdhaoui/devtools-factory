# CLAUDE.md

Rules for the devtools workspace. The global rules of the user apply too.

## Start of a session

- Read `FOLLOWUP.md` at the workspace root first. `FOLLOWUP.md` holds the mission, the build order and every closed decision.
- Load the skill `forge-skills:meta` and the skill that it names for the task.
- Put the same rules in the first paragraph of the prompt of every subagent. Every subagent runs on model opus.

## Run forge by its pinned path

Run `~/workspaces/devtools/.forge/bin/forge`. `forge-factory sync` installs the version that `forge-factory.yaml` declares at that path. A forge older than v0.48.0 cannot read the `engines` entry of the `forge.yaml` files here and fails with `type is required`.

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

| Folder | Content |
|---|---|
| `core/src` | `types`, `port` and `controller`. No I/O |
| `app/src` | `adapter`, `driver` and `bin` of the command line tool |
| `ls/src` | `adapter`, `driver` and `bin` of the language server |

The manifest of the app crate sits at the repository root and points at `app/src`, because forge-factory lists the root folder of every Rust repository as a crate. The key `cargoMembers` in `forge.yaml` names the other crates.

A port trait lives in `core/src/port`. A controller consumes the port. An adapter implements the port. A driver never touches an adapter.

## Code

- Write no comment. The stage `no-comment` refuses a comment in a Rust file. The Go code of vib v1 keeps its comments until the Rust version replaces it.
- A test name is a full sentence.
- A generated file is named `zz_generated` and is never edited by hand.
- A test that writes files uses a temporary home folder.

## Git

- Work on main. Commit after the gates pass. Push only after the user says so.
- Never run `checkout`, `switch`, `restore`, `stash`, `reset`, `revert`, `clean`, `rm`, `rebase` or `commit --amend`.
- Start a commit subject with one emoji: ⚠ breaking, ✨ feature, 🐛 fix, 🌱 chore, 📖 docs, 🧹 tests.
- Never name an assistant in a commit, a pull request or a file header.
- The factory is public. Write no email address, no secret, no name of a private repository or script and no fact about the machine or the private setup of a user into a file here.
