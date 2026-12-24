# FOLLOWUP

Mission: vib manages a whole shell and editor setup on every machine as the only setup tool. Each tool of this workspace gets a language server in Rust and a thin Neovim plugin.

Every step below names its number in the build order.

## Now

Items under this heading run in parallel.

- Step 1. The devtools workspace exists with compiling skeletons of `vib`, `rust-lsp-common` and `cvgen`. `vib` and `cvgen` are one crate each since 2026-12-24, and the test stage `layers` keeps the layers apart. Alexandre has not tried the workspace yet.
- Step G. No test stage compares the generated files of `vib` and `cvgen` with the output of the generators. The engine `generated-drift` refuses forge v0.50.10, because `forge-dev-codegen` requires forge v0.49.0. Add the stage `generated` after `forge-dev-codegen` requires the forge version of this workspace.
- Step G. The main program without private crates, the config generator and the table of port kinds are on GitHub in `forge-dev-codegen`.
- Step G. Agents build the port kinds for files, programs, git and cron with atomic writes and rollback, the command cell, and the strict direction of ports.
- Step 2 preparation is finished. 174 recorded cases hold the output of the Go version of vib.

## Next

- Step G, generators. Step G comes after step 1 and before step 2. Build the generators for commands, parameters, ports, changes, end to end cases and the coverage linter in `forge-dev-codegen`. Build the generator `lsp-rust` in the same step. The generators are complete before vib core starts.
- Step 2, vib core. Step 2 starts after step G. Build types, namespaces, validation, resolvers, render, `check`, `get`, `grep` and the output formats yaml, json, name and table. Correct the six examples and test each example.
- Step 3, vib files. Build ScriptSet, FileSet, DocSet, CronJob, the record, the guardrails, read-only copies, the provenance line, `diff` and `apply`. Write one test per guardrail in a temporary home directory.
- Step 4, vib sync. Build `backup`, `sync`, the signature check, the secret scan, Repository, Workspace, `list`, `describe` and the public Claude skill.
- Step 5, vib setup. Build `install.sh` with a sha256 check and a terminal UI in ratatui. Reuse the plan, confirm and run flow of github-cleaner.
- Step 6, language server base. `rust-lsp-common` waits for the generator design. Build `rust-lsp-common` after the approval of both designs. Build the language server of vib and `vib.nvim` from the generators afterwards.
- Step 7, CV tool. Build `cvgen` with its language server and `cvgen.nvim`. The whole step waits for step G. The language server of cvgen waits for `rust-lsp-common`.
- Step 8 happens outside this workspace. Steps 7 and 8 do not depend on each other.
- Step 9, forge. Add one MCP tool to forge that returns its schema. Build `forge-ls` and `forge.nvim`.
- Step 10, release v2.0.0 of vib through forge. Add a build stage and a release stage to the pipeline before step 10.
- Add `forge-ls`, `vib.nvim`, `cvgen.nvim` and `forge.nvim` to `forge-factory.yaml` when their step starts.
- Tests that apply to every vib step: a temporary home directory covers setup, apply, a local edit, a conflict, a profile change, a removed script and an unsigned commit.
- Test for `vib.nvim`: Neovim refuses `:w` on a managed copy and accepts `:w!`.

## Waiting on a human

- Approve the design of the language server base before step G9.
- Approve the later GitHub repositories `forge-ls`, `vib.nvim`, `cvgen.nvim` and `forge.nvim` when their step starts.
- Confirm each step in real use before the next step that depends on it starts.

## Deferred

- Pipeline and version numbers wait until every tool is built. Work happens in the local factory. Open questions are a small factory inside the repository of one tool, versions across several repositories, and `forge-dev-codegen` as a member of the forge-factory workspace.
- Storage types for vib other than files in a git repository. The storage port allows another type later.
- Word output of the CV tool in Rust. Word output stays in Python at first and reads the parsed CV from Rust as JSON.

## Decided

Rules for all phases, 2026-12-23:

- All research and all building work runs in subagents. Independent parts run in parallel. Every subagent runs on the newest Opus model. Set model opus on every Agent call.
- vib, its installer, its terminal UI and every language server are written in Rust. No agent compares languages for them or recommends Go, Python or Lua.
- Generators are written in Go.
- Each `.nvim` repository is pure Lua and as small as possible.
- Work on vib happens on main. No feature branch.
- Stop and ask Alexandre at every design choice. Present each design with mermaid diagrams before building.
- Ask Alexandre before a push to GitHub and before a new GitHub repository.
- A plan covers every open request of Alexandre and never only the newest one.

Workspace, 2026-12-23:

- The workspace is `~/workspaces/devtools`.
- `devtools-factory`, `devtools-state` and `rust-lsp-common` are public repositories.
- Each tool becomes one Rust crate with one directory per layer. A test stage compiles four parts of the crate, so a wrong import between layers is a compiler error. Neovim runs the same check on save.
- Generator addresses run the local checkout of `forge-dev-codegen`. The workspace uses the released forge-factory v0.51.0.
- Adapter ports go into controllers. Controller ports go into drivers. Every layer can use the types. A driver never sees an adapter port. Decided on 2026-12-24.
- Every port kind is named as an action, such as `readClock` and `writeFile`.
- vib refuses a mistake in a YAML file and explains the fix. Breaking changes of vib are welcome.
- `vib sync` shows one list and asks one question.
- `cdw` enters a workspace or a repository and uses fzf as the picker. No script named `repos` gets built.

Pipeline and tests, 2026-12-23:

- The pipeline runs only on the local machine. The pipeline has one stage named `test`, keeps its records in `.forge-ci/state` and pushes nothing.
- A release step joins the pipeline before v2.0.0 of vib.
- The end to end cases run inside one bubblewrap sandbox around the whole stage. bubblewrap is a Linux program that hides the home directory and the network from a test.
- Each end to end case has its own directory. The stage fails when bubblewrap is missing.
- The Go release workflows `release.yaml` and `goreleaser.yaml` are deleted from vib.

Specs and generators, decisions of Alexandre on 2026-12-23:

- Generators, port kinds and spec formats live in `forge-dev-codegen`. A port kind is a type of outside access such as file, git, cron or program.
- `rust-cli-common` gets no repository. The code is generated inside each repository.
- The generator `hexagonal-rust` writes main for tools and servers.
- The specs use the words port and change. The word effect is no longer used.
- Every key in a YAML spec generates code. An informational key is forbidden, because text that generates nothing drifts away from the code.
- A parameter is declared once in the spec. The flag, the environment variable and the config file entry of the parameter are generated.
- No catch-all parameter for isolation or testing exists. Each outside dependency, such as the home directory, gets an ordinary parameter that users can use too.
- A command declares its ports and fills a list of changes. Generated code shows the changes, asks for confirmation and performs the changes with atomic writes and rollback. Decisions, such as the comparison of two files, stay in handwritten Rust.
- End to end cases are declared in YAML. A linter requires a case for every command, every parameter, every declared error and every declared change.
- The generators are complete before vib core starts. `rust-lsp-common` waits for the generator design.
- The allowed keys of a YAML file exist in one schema. The command line and the language server both use that schema.

vib design, 2026-12-23:

- vib is built before the CV language server.
- The Rust version of vib is v2.0.0. The last Go release is v1.0.0. The API group is `vib.amahdha.com`.
- The Rust version keeps the resource model and the command names. The Rust version does not copy the Go behavior.
- `~/.config/vib/config.yaml` holds what differs per machine: namespaces, profile and signature check. vib refuses a missing setting by name.
- `~/.local/share/vib/NAME/` holds one git repository per namespace with `config.yaml`, `resources/`, `scripts/`, `files/` and `docs/`.
- A profile is named after a machine type, for example linux or wsl. vib refuses by name a profile that names a missing set.
- Resource kinds are ExpressionSet, Resolver, Profile, ScriptSet, FileSet, DocSet, CronJob, Repository and Workspace.
- CronJob installs a cron job.
- ScriptSet places a directory of scripts in `~/.local/bin`. Each script has a one line description in the YAML. vib refuses a script without a description and a description without a script.
- A script is preferred over an alias or a function. A function that changes the current shell cannot become a script.
- FileSet places files at the same path under the home directory. DocSet is a directory of notes that vib never copies to the home directory.
- Repository is a git repository that vib clones when missing and never changes afterwards. Workspace is a factory that vib hands to `forge clone`.
- vib refuses a set whose name equals a resource kind. `vib get notes todo.md` works for a DocSet named notes.
- Commands are `setup`, `diff`, `apply`, `backup`, `sync`, `render`, `check`, `create`, `get`, `list`, `describe`, `edit`, `delete` and `grep`.
- `vib diff` prints the changed lines exactly like `git diff` with colors. A parameter gives structured JSON output.
- Push on sync and the check of commit signatures are choices in `vib setup`. `vib setup` recommends the signature check.
- Every kind has its own validation in the crate `vib`. `vib check`, `vib apply`, the storage layer and the language server of vib call the same code.
- The Claude skill is public and lives in the vib repository. The vib repository is also a Claude Code plugin marketplace. The skill has at most 25 lines and names no private script. A test runs every command that the skill names.

vib guardrails for managed files, 2026-12-23:

- vib records the path, sha256, mode and owning resource of every file it writes. vib never deletes a path that is not in the record.
- vib compares the sha256 of a file with the record before a change. vib refuses by name a file that differs and a file that vib does not know. `vib backup PATH` takes an unknown file over.
- A path in YAML is literal and relative to the home directory. vib refuses `$`, `~`, `*`, `?`, `..` and absolute paths. vib never calls a shell to write or delete.
- vib refuses a path with a symlink in any parent directory and opens files relative to the home directory handle.
- vib has no recursive delete. vib removes a directory only when vib created the directory and the directory is empty.
- vib checks the whole plan first, takes a lock, writes a temporary file and renames the file into place.
- vib refuses by name a profile in which two resources claim one path.
- vib refuses a script name that hides a system command unless the YAML declares it.
- vib applies only commits signed by a key in the local allowed signers file when the signature check is on. The choice and the keys stay local.
- vib scans for secrets before each commit and each push. A missing scanner stops the command.
- A copy has mode 0444 and a script has mode 0555. A FileSet declares `writable: true` for a file that a program writes itself.
- Each copy carries one provenance line that names its source and the command `vib edit`. Each FileSet and ScriptSet declares the comment syntax or `none`.

Language servers, 2026-12-23:

- `rust-lsp-common` holds the message loop, the open documents, YAML parsing with positions, the text position conversion and the generic rules. The crates are lsp-server, gen-lsp-types and granit-parser.
- `lsp.yaml` declares one server. `lsp-rust` reads `lsp.yaml` and writes `zz_generated` files. `lsp-rust` lives in `forge-dev-codegen`.
- Each Neovim plugin has one generated file named `plugin/zz_generated_NAME.lua`.
- The language server of vib runs shellcheck on the exact YAML line and completes names from the profile. The language server of vib warns in a managed copy and offers a jump to the source file.
- The language server of cvgen reports the linter rules while typing and the page count on save. `cvgen` holds no CV text.
- `forge-ls` reports unknown and missing keys, completes engine URIs and spec fields and runs a stage as a code action.
