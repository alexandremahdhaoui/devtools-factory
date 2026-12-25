# FOLLOWUP

Mission: vib manages a whole shell and editor setup on every machine as the only setup tool. Each tool of this workspace gets a language server in Rust and a thin Neovim plugin.

Every step below names its number in the build order.

## Now

- Step 2, vib core. `vib render`, `vib grep`, `vib lint` and `vib lsp` are built on this machine, and all test stages of vib are green. The push waits for the new generators. `vib get` waits for an answer.
- Step G. The port kind `readTypedDocuments` finds YAML files, checks the files and gives typed values to a controller. The port kind and the output formats of a command wait for their complete test run.
- Step G. The generator for Helm charts works for every language and runs its complete tests.
- Step G. An agent builds `e2e-test-runner`, the program that plays all end to end cases.
- Step G. An agent builds the generators for Go programs.
- Step G. A signed registry of all forge engines is built and waits for the key pair of Alexandre.

## Next

- Step 9, forge. Build `forge-ls`, `forge.nvim` and the hook for Claude Code. A hook is a command that Claude Code runs by itself after each edit. Step 9 and step 2 run at the same time since 2026-12-25. The design of the forge server for `forge-ls` is ready and waits for an answer.
- Step G, open parts. Give the config loaders of Go, Python and TypeScript the parameter `configFile`, lists and enums. The new config loaders are built on this machine, and their complete tests run together with the tests of the Helm charts.
- Step G, container images. Build the generated container images after the answers on the design.
- Step G. No test stage compares the generated files of `vib` and `cvgen` with the output of the generators. Add the stage `generated` after the answer on the version of the generators.
- Correct the section Crates in `CLAUDE.md` of this workspace, because the section does not name `controllers.yaml`.
- Step 2, vib core. Build `vib get`, a second namespace and the output formats yaml, json, name and table. Correct the six examples and test each example.
- Step 3, vib files. Build ScriptSet, FileSet, DocSet, CronJob, the record, the guardrails, read-only copies, the provenance line, `diff` and `apply`. Write one test per guardrail in a temporary home directory.
- Step 4, vib sync. Build `backup`, `sync`, the signature check, the secret scan, Repository, Workspace, `list`, `describe` and the public Claude skill.
- Step 5, vib setup. Build `install.sh` with a sha256 check and a terminal UI in ratatui. Reuse the plan, confirm and run flow of github-cleaner.
- Step 6, language server of vib. Build the language server of vib and `vib.nvim` with the generator `lsp-rust`. The port kind `readProgramOutput` reads the output of shellcheck for the language server and is built on this machine.
- Step 7, CV tool. Build `cvgen` with its language server and `cvgen.nvim`. Step 7 comes after vib. The generators for the step exist.
- Step 8 happens outside this workspace. Steps 7 and 8 do not depend on each other.
- Step 10, release v2.0.0 of vib through forge. Add a build stage and a release stage to the pipeline before step 10.
- Add `forge-ls`, `vib.nvim`, `cvgen.nvim` and `forge.nvim` to `forge-factory.yaml` when their step starts.
- Tests that apply to every vib step: a temporary home directory covers setup, apply, a local edit, a conflict, a profile change, a removed script and an unsigned commit.
- Test for `vib.nvim`: Neovim refuses `:w` on a managed copy and accepts `:w!`.

## Waiting on a human

Questions that block work:

- Step G. Create the key pair that signs the registry of engines. The release of the registry waits for the key.
- Step 2. Which files does `vib get` read, what does its table show, and may a controller return a type of the OpenAPI document?
- Step 2. May vib ask bash with `bash -n` for grammar mistakes inside a function? A function without `fi` stops the complete profile today.
- Step 9. Does `forge-ls` share one running forge, or does `forge-ls` start a new forge for each question? A study measured both ways and recommends a new forge for each question.
- Step G. What is the form of an end to end case with several steps?
- Step G. How do the specs declare a container image?
- Step G. Nine choices for the Go generators wait, for example the name of the driver in a program without Kubernetes.
- Step 3. What does `vib sync` do without a network, and does `vib apply -f` place the files of its one resource at once? `vib apply` without a file does not exist, and `vib sync` makes the machine equal to the repository.
- Step G. Which version of `forge-dev-codegen` does this workspace use? forge asks for a version since v0.57.0, and the newest generators need a controller. `vib` has its first controller in a commit on this machine, and `cvgen` has no controller yet. Local commits move four repositories to forge v0.57.0 and wait for this answer.

Questions that block nothing today:

- Step 5. Does `vib setup` show its changes inside the terminal screen or after the screen closes?
- May a language server mark a problem as a warning beside an error?
- Does a language server refuse a relative path in a finding, or does the server complete the path?
- How long may an editor wait for an engine that does not answer?
- May a person add a file with small conversions in `src/types`?
- May a declared error message repeat a value that the client sent?
- How long may a generated server finish open requests after a stop signal?
- May a person choose the name of the variable and of the flag for the address of a generated server?
- May a UDP session move to a new address without a new login, and may its end run beside the other sessions?
- Is the loop with the Go standard library right for a reconciler without Kubernetes?
- How does the linter of the reconcilers know which label domains belong to different owners?
- May a generated config key drop a word that stands twice, as in `entry_verifier_secret_secret`?
- Do ten new refusals of the YAML readers stay, for example for an unknown tag?
- May an unquoted number be the name of an entry in a YAML map, as in `8080: {}`?
- How does an engine declare an own command, such as `e2e-test-runner explain CASE`?
- May an end to end case expect an empty output, and may a case use a short flag such as `-o`?
- May an agent see or give a secret parameter of a command?
- Does a tool choose the time limit and the largest answer of the port kind `readProgramOutput`, and may a controller give the program an input text?
- Six choices for the tool `lint` of forge are open. The first three are the place of a mistake in `controllers.yaml`, the way of the `forge-lint` findings to the editor, and documents for `forge-factory.yaml` and `forge-ci.yaml`. The other three are the part of a document for a file such as `wiring.yaml`, the answer for a generated file that somebody changed, and the line of a mistake in a proto file.

Finished work that Alexandre has not confirmed:

- Step 1. The devtools workspace exists with compiling skeletons of `vib`, `rust-lsp-common` and `cvgen`. `vib` and `cvgen` are one crate each since 2026-12-24, and the test stage `layers` keeps the layers apart. Alexandre has not tried the workspace yet.
- Step G. The main program without private crates, the config generator and the table of port kinds are on GitHub in `forge-dev-codegen`.
- Step G. The port kinds for files, programs, git and cron with atomic writes and rollback, the command cell and the strict direction of ports are on GitHub since 2026-12-24.
- Step G. The end to end cases with their coverage linter are on GitHub since 2026-12-24.
- Step G. The layout with `controllers.yaml` and the adapters with one file per function are on GitHub since 2026-12-25.
- Step G. The generator `lsp-rust` and the crate `rust-lsp-common` are on GitHub since 2026-12-25.
- Step G. The ports of `tui-rust` for terminal screens are on GitHub since 2026-12-25.
- Step G. The generator `reconciler-go` is on GitHub since 2026-12-25.
- Step G. The forge skills in version 0.5.0 describe the new layout and are on GitHub since 2026-12-25.
- Step 9. forge v0.59.0 is released since 2026-12-25. The allow list, the tool `openapi` in every generated engine and the check of `forge.yaml` with line numbers are part of the release. The tool `lint` of forge-dev names each mistake in seven kinds of spec files with its line.
- Step 2 preparation is finished. 174 recorded cases hold the output of the Go version of vib.

Approvals for later steps:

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
- Ask Alexandre before a push to GitHub and before a new GitHub repository. The decision of 2026-12-25 on pushes replaces the part on pushes, and a new repository still needs a yes.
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
- A command declares its ports and fills a list of changes. Generated code shows the changes, asks for confirmation and performs the changes with atomic writes and rollback. Decisions, such as the comparison of two files, stay in handwritten Rust. The decision of 2026-12-24 on `controllers.yaml` moves the ports from the command to the controller.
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
- Commands are `setup`, `diff`, `apply`, `backup`, `sync`, `render`, `lint`, `create`, `get`, `list`, `describe`, `edit`, `delete` and `grep`.
- `vib diff` prints the changed lines exactly like `git diff` with colors. A parameter gives structured JSON output.
- Push on sync and the check of commit signatures are choices in `vib setup`. `vib setup` recommends the signature check.
- Every kind has its own validation in the crate `vib`. `vib lint`, `vib apply`, the storage layer and the language server of vib call the same code.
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

Specs and generators, decisions of Alexandre on 2026-12-24:

- One controller serves several drivers and knows no protocol. The file `controllers.yaml` at the root of a project declares the types, the controllers and their ports.
- Commands and servers stand in `src/driver`. Generated clients stand in `src/adapter`. A driver never changes files and never starts programs.
- The generator writes every adapter. A person writes the struct in `adapter.rs` and one file per function. An adapter made completely by hand is refused.
- The API document defines the outside model, and the program has its own types. A controller returns a struct and never a finished text.
- A command takes words without a flag, such as `vib describe morning`. General parameters work before and after the command. Only the flag `--force` skips the question before a change.
- Every program has the parameter `configFile` with a default path. The author changes the default in the spec, and the user changes the path.
- A secret has at least 8 characters, and only a text can be a secret. A database holds only the digest of a secret. A digest is a fixed fingerprint of a text.
- The key `note` goes away, because the key generates nothing. The key `description` stays, because the help text prints it.
- The generator refuses every part of an API document that it cannot generate. A generated server never changes a text by itself.
- A test stage that finds 0 tests fails. The cases stand in `e2e/cases.yaml`.
- A run of a reconciler finds the current state, does one step and ends. Nobody declares a next state. A linter proves that every case is covered.
- The YAML of a reconciler lists the things that the reconciler manages. A pattern names the labels that belong to the program.
- A UDP session ends after an idle time from the config, 60 seconds by default. A closing message ends a session early, and a silent client sends a heartbeat.
- Every step gets built completely. Alexandre refused a shorter plan that reaches vib faster.
- Every YAML text uses block style with one key per line. Braces and square brackets are allowed only for an empty map or an empty list.

Language servers and forge, decisions of Alexandre on 2026-12-24:

- The design of the language server base is approved. The form of `lsp.yaml` is approved too.
- OpenAPI is the only format for a schema. Every engine returns its own OpenAPI document. An unknown key is always refused.
- `forge-ls` gets built directly after the generator `lsp-rust` and before vib core.
- Claude Code uses a hook after each edit, so a subagent sees a mistake at once.
- forge starts only engines and repositories on an allow list. Everything below github.com/alexandremahdhaoui is allowed by default.
- Go programs get the same generators as Rust programs. A command and its tool for agents come from one declaration.
- Only the steps 5, 8 and 10 wait until Alexandre has used the result himself. Work on the other steps continues after tests and review.

Decisions of Alexandre on 2026-12-25:

- Agents push a finished branch of an existing repository after a passed review and after all test stages on exactly the pushed commit.
- At most 8 subagents run at once. Nobody cancels a running subagent.
- The stage lint only reports and never changes a file. Formatting belongs to `forge build`.
- A test environment has no fixed time limit of 15 minutes, and no new setting replaces the limit.
- The names of the editor steps in `e2e/cases.yaml` are accepted.
- The work continues without waiting for Alexandre. Design decisions stay with him and become questions.
- vib core and `forge-ls` get built at the same time.
- A text in YAML is a text. vib refuses the unquoted number `PORT: 8080` where a text is expected and asks for quotes.
- Only the directory of a repository names the namespace of a resource. The key `namespace` in `metadata` is refused.
- A command declares its output formats and its default format. A default always stands under its own key and is never implied.
- `forge-ls` asks a running forge through the port kind `callTool`. All `forge-ls` share one forge, and no forge stays open without a user.
- The key `x-listen-protocol` with `TCP` or `UDP` marks a setting on which a program listens.
- The key `runArgs` names the start command of a container.
- Every generated server answers health checks.
- One program `e2e-test-runner` plays the end to end cases. Custom code is an engine in Go or Rust. Errors get injected at a port, off by default.
- The commands and tools that report mistakes are named `lint`, never `check`.
- The driver that starts the reconcilers of a Kubernetes operator is `internal/driver/operatordriver`.
- Breaking changes are fine in every repository, because nobody else uses the tools yet. No old name and no compatibility code stays.
- No repository uses an unmaintained library, and all dependencies stay up to date.
- `vib apply -f FILE` handles exactly the one resource in the file. `vib apply` without a file does not exist.
- `vib sync` makes the whole machine equal to the repository and also commits, fetches and pushes.
- vib refuses a variable name that the shell cannot use, a value in a set of the resolver `plain`, an alias without a value, a set that a profile names twice, and a missing name in `vib get`.
- vib prints JSON as a list when the user names no resource. vib keeps `&` and emoji as normal characters and leaves empty keys out.
- The lint command of vib comes from the generator of the language server. A resolver writes the placeholder `%l` for single quotes, and `vib grep` uses the crate `regex`.
- The language server declares an event that asks a controller for the OpenAPI document of an engine.
- A pattern of files in `lsp.yaml` may hold `**` for any number of directories.
- An action of a language server may insert a text or run a command of forge.
- A tool may exist without own commands, so `forge-ls` offers only `lsp` and `lint`.
- The hook for Claude Code lives in the repository `forge-skills`.
- `forge-ls` supports `forge.yaml` first and leaves out `config/config.yaml`.
- All reconcilers of a Go program stand in one directory. The Go types of Kubernetes kinds stand in `internal/types/v1alpha1types`, and the definitions of the kinds stand only in the Helm chart.
