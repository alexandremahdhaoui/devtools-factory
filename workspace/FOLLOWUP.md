# FOLLOWUP

Mission: vib manages a whole shell and editor setup on every machine as the only setup tool. Each tool of this workspace gets a language server in Rust and a thin Neovim plugin.

Every step below names its number in the build order.

## Now

- Step G, own generators in forge. forge, forge-ci, forge-factory and forge-register move to the generators of `forge-dev-codegen`. Alexandre called this move particularly important on 2026-12-31.
- Step G. This workspace uses forge v0.75.0. forge v0.75.0 brings the required key `requestTimeLimit` for generated servers in Go and Rust. The key says how long a request may take to arrive completely, for example `30s`, and has no default value. forge-ci v0.75.0 always records the lock files and refuses the entry `dependency-lock`.
- Step G. forge v0.74.0 was released on 2026-12-31. forge v0.74.0 brings git for several repositories in one command, error answers in the form of the web standard RFC 9457, and log lines in JSON. A declared error of a generated server can have the optional key `retryAfter`, for example `retryAfter: 1m30s`. The key `retryAfter` tells a client how long the client waits before the next try.
- Step G. forge v0.73.0 was released on 2026-12-31. A generated program now names all missing settings in one message. A generated program refuses to start when its SQLite file holds other tables and lacks a table of the program. forge-ci shows each line of a running stage at once and hides the secrets of the environment in its output and in its records.
- Steps 2 to 5. The commands `render`, `get`, `describe`, `grep`, `lint`, `lsp`, `sync`, `diff`, `edit`, `setup`, `apply` and `restore` of vib work, and all nine test stages are green.
- Step 4, start of a shell. `vib sync` checks the shell code and writes one file for each repository. A new shell loads only these files, so a mistake in a YAML file never removes the aliases of a new shell. A changed alias works after the next `vib sync`.
- Step 4, git in vib. vib on GitHub commits, merges and pushes each repository that has an address. `vib apply` saves the resources of a YAML file, and `vib restore` brings back an old commit. `vib get all --all-namespaces` lists the resources of all repositories. vib installs files from Git only when every commit is trusted, and searches the commits for passwords before each commit and each push.
- Step 4, search for passwords. The public repository `rust-betterleaks` exists since 2026-12-31. The library `rust-betterleaks` compiles betterleaks into vib, so nobody installs a second program.
- Step G, security of `gitFetch` in released versions. `gitFetch` is the port kind that fetches commits from a remote repository and verifies their signatures. Before v0.68.0, `gitFetch` could return a commit that nobody had verified, when another `git fetch` moved the branch during the verification. A Rust program that uses `gitFetch` has this security problem when v0.55.0 to v0.67.0 generated the program. A Go program that uses `gitFetch` has this security problem when v0.67.0 generated the program. Please generate each program that uses `gitFetch` again with v0.68.0 or a newer version.
- Step G, security of `gitFetch` in v0.74.0. Up to v0.73.0, `gitFetch` accepts an unsigned commit that the local clone already holds, for example after `git pull`. From v0.74.0 on, `gitFetch` trusts a commit only when a key from the file `allowed_signers` signed the commit and each parent of the commit is trusted too. A signed commit without a change and with the message `Trust HASH` accepts the commit HASH and all commits before HASH. From v0.74.0 on, `gitFetch` with `allowed_signers` also refuses a repository with an unfinished merge or rebase. Please generate each program that uses `gitFetch` again with v0.74.0 or a newer version.
- Step G. The versions v0.66.0 to v0.72.0 of forge were released from 2026-12-28 to 2026-12-30. The seven versions added the port kinds for git and cron in Go, one choice of storage for each domain, and metrics and traces in generated servers. From v0.69.0 on, the generators read the words `yes`, `no`, `on` and `off` without quotes as texts, so a boolean setting needs `true` or `false`.
- Step 9. The public repository `forge-ls` is on GitHub since 2026-12-28 and handles seven kinds of files. The pipeline of this workspace also tests `forge-ls`.
- Step 9. The public repository `forge.nvim` is on GitHub since 2026-12-31. The plugin shows the mistakes of forge files in Neovim. The pipeline also tests `forge.nvim`, and the stage `neovim` needs Neovim 0.12 or newer and the repository `forge-ls` in the same workspace.

## Next

- Step 9, forge. Build the hook for Claude Code in the repository `forge-skills`. A hook is a command that Claude Code runs by itself after each edit.
- Step G, container images. Build the generated container images and sign them with an own key.
- Step G. No test stage compares the generated files of `vib` with the output of the generators. Add the stage `generated` to `vib`.
- Step 3, vib files. Build DocSet and CronJob.
- Step 4, vib sync. Build Repository, Workspace and the public Claude skill.
- Step 5, vib setup. Build `vib uninstall` first and the terminal screen of `vib setup` after it. `vib uninstall` removes the block in the shell file and every file that vib placed, with the same list and question as `vib sync`. The repository of the user stays.
- Step 6, language server of vib. `vib lsp` already shows the mistakes of `vib lint` in an editor. Add shellcheck, the completion of names, the jump to the source file and the plugin `vib.nvim`.
- Step 7, CV tool. Build the CV tool with its language server and its Neovim plugin outside of this workspace. Step 7 comes after vib. The generators for the step exist.
- Step 8 happens outside this workspace. Steps 7 and 8 do not depend on each other.
- Step 10, release v2.0.0 of vib through forge. Add a build stage and a release stage to the pipeline before step 10. Condition for step 10: a released program of vib comes with the license texts of its Go modules and Rust crates. The constant `LICENSES` of `rust-betterleaks` contains the texts of the Go modules.
- Add `vib.nvim` to `forge-factory.yaml` when its step starts.
- Tests that apply to every vib step: a temporary home directory covers setup, apply, a local edit, a conflict, a profile change, a removed script and an unsigned commit.
- Test for `vib.nvim`: Neovim refuses `:w` on a managed copy and accepts `:w!`.

## Waiting on a human

Questions that block nothing today:

- May a UDP session move to a new address without a new login? A new login is recommended, because a stolen session number is then useless.
- Who may read the files that vib installs? The recommended answer is only the owner of the files.

Answers that follow from the five rules of 2026-12-30. Alexandre did not decide these answers, and each answer is open for an objection of Alexandre:

- A language server refuses a relative path in a finding and names the method.
- The time limits for the start of an engine are built in, listed in a file and changeable.
- A person may add a file with small conversions in `src/types`.
- A declared error message may repeat a value that the client sent. The generator refuses a secret and a personal value in the message.
- The author of a server states how long the server finishes open requests after a stop signal.
- The end of a UDP session runs beside the other sessions.
- A reconciler without Kubernetes uses a loop with the Go standard library.
- The linter of the reconcilers knows the owners of label domains from the public list in `golang.org/x/net/publicsuffix`.
- A generated config key never repeats a word, so `entry_verifier_secret_secret` gets a shorter name.
- The ten new refusals of the YAML readers stay, for example for an unknown tag.
- An unquoted number as the name of an entry in a YAML map is refused, as in `8080: {}`.
- An engine declares an own command in `cli.yaml`, such as `e2e-test-runner explain CASE`.
- An end to end case writes `stdout: ""` for an empty output and may use a short flag such as `-o`.
- The port kind `readProgramOutput` requires `timeLimit`. The largest answer is built in, and a controller may give the program an input text.
- `forge-lint` gets an own tool that answers its findings as data for the editor.
- `forge-factory.yaml` and `forge-ci.yaml` get OpenAPI documents.
- A fixed name connects a file such as `wiring.yaml` with its part of a document.
- `lint` reports a generated file that somebody changed as an `error`.
- A mistake in a proto file gets an own field for its line.
- Only the flag `--force` continues beside a broken part, and no environment variable does the same. The output names each part that vib left out.
- vib stops at an installed file that somebody edited. The flag `--force` overwrites the file and prints the lost lines.
- Every commit needs the signature of a known key. A signed commit with the message `Trust HASH` accepts an older history. Derived on 2026-12-31.

Finished work that Alexandre has not confirmed:

- Steps 2 to 5. vib with git and the search for passwords is on GitHub. The move of a first machine to vib is prepared and tested. Alexandre starts the move and has not tried `vib setup` and `vib sync` yet.
- Step 1. The devtools workspace exists with `vib` and `rust-lsp-common`. `vib` is one crate since 2026-12-24, and the test stage `layers` keeps the layers apart. Alexandre has not tried the workspace yet.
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

- Confirm each step in real use before the next step that depends on it starts.

## Deferred

- Pipeline and version numbers wait until every tool is built. Work happens in the local factory. Open questions are a small factory inside the repository of one tool, versions across several repositories, and `forge-dev-codegen` as a member of the forge-factory workspace.
- Storage types for vib other than files in a git repository. The storage port allows another type later.
- Word output of the CV tool in Rust. Word output stays in Python at first and reads the parsed CV from Rust as JSON.
- `forge@latest`. The command installs an old release until version 1 of forge is released with a number above v1.0.2. The guides of forge name a fixed version until then.

## Decided

- 2026-12-25. Metrics, logs and traces go to GreptimeDB for 30 days. Events go to Parquet files for years, and DuckDB queries them. Each product stands behind an adapter.
- 2026-12-29. `vib sync --namespace NAME` and `vib diff --namespace NAME` handle only the files of this one repository. Only a sync of the default repository changes `~/.bashrc`. vib stops and explains when a file moved from one repository to another, and a complete `vib sync` moves the file.
- 2026-12-29. The user of a generated program chooses the kind of storage once for each domain. A domain is one topic of the program with its own data. The key is `storage`, the path has no default, and the flag contains the domain, for example `--hotel-storage`.
- 2026-12-29. `vib sync` works with git on the branch that is checked out and uses the `address` of the config. A repository without an address gets only its files installed. vib stops and explains after a rewritten history.
- 2026-12-29. A generated server without an address for its metrics writes them as files into the directory `observability`. The name of the adapter in `wiring.yaml` stays the name of the port plus the kind.
- 2026-12-31. The name `requestTimeLimit` is accepted.
- 2026-12-31. The name `secretNames` is accepted. Each engine of forge-ci answers this list with the names of environment variables that hold its passwords and tokens, for example `FORGE_CI_GITHUB_TOKEN`. forge-ci hides the values of these variables.
- 2026-12-31. The name `requests.timeLimit` is accepted. This optional key in `forge-register.yaml` says how long forge-register waits for one answer of a server, for example `30s`.
- 2026-12-31. The name `requests.maxConsecutiveFailures` is accepted. This optional key in `forge-register.yaml` says after how many requests in a row without an answer forge-register stops asking a server, for example `3`.
- 2026-12-31. vib has no `install.sh`. A user downloads one program and starts `vib setup`. The setup and the removal are parts of this program.
- 2026-12-31. `vib setup` without flags opens a screen in the terminal. The same setup works with flags for a script. Without a terminal, vib names each missing flag and stops.
- 2026-12-31. `vib.nvim` and `forge.nvim` are approved as public repositories.
- 2026-12-31. A generated server stores each event of an event stream once in one list for all clients. The author states the size of the list with the key `keptEvents` in `wiring.yaml`, for example `keptEvents: 8MB`. A client that reads too slowly gets the event `reset` and reads the current state again.
- 2026-12-31. Container images get an own signing key. The key for the releases never signs an image.

Rules for all phases, 2026-12-23:

- All research and all building work runs in subagents. Independent parts run in parallel. Every subagent runs on the newest Opus model. Set model opus on every Agent call.
- vib, its terminal UI and every language server are written in Rust. No agent compares languages for them or recommends Go, Python or Lua.
- Generators are written in Go.
- Each `.nvim` repository is pure Lua and as small as possible.
- Work on vib happens on main. No feature branch.
- Alexandre decides the important design questions. The five rules of 2026-12-30 answer the small questions. Present each new design with mermaid diagrams before building. Changed on 2026-12-30.
- Ask Alexandre before a new GitHub repository.
- A plan covers every open request of Alexandre and never only the newest one.

Workspace, 2026-12-23:

- The workspace is `~/workspaces/devtools`.
- `devtools-factory`, `devtools-state`, `rust-lsp-common` and `rust-betterleaks` are public repositories.
- Each tool becomes one Rust crate with one directory per layer. A test stage compiles four parts of the crate, so a wrong import between layers is a compiler error. Neovim runs the same check on save.
- The workspace uses the released forge-factory.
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
- A controller declares its ports in `controllers.yaml` and fills a list of changes. Generated code shows the changes, asks for confirmation and performs the changes with atomic writes and rollback. Decisions, such as the comparison of two files, stay in handwritten Rust. Changed on 2026-12-24.
- End to end cases are declared in YAML. A linter requires a case for every command, every parameter, every declared error and every declared change.
- The allowed keys of a YAML file exist in one schema. The command line and the language server both use that schema.

vib design, 2026-12-23:

- vib is built before the CV language server.
- The Rust version of vib is v2.0.0. The last Go release is v1.0.0. The API group is `vib.amahdha.com`.
- The Rust version keeps the resource model. The Rust version does not copy the Go behavior.
- `~/.config/vib/config.yaml` holds only what cannot stand in a repository, for example the address of each repository and its profile. vib refuses a missing setting by name. Changed on 2026-12-25.
- `~/.local/share/vib/NAME/` holds one git repository per namespace with `resources/`, `scripts/`, `files/` and `docs/`. The shared settings stand in the spec of the `Profile`. Changed on 2026-12-25.
- A profile is named after a machine type, for example linux or wsl. vib refuses by name a profile that names a missing set.
- Resource kinds are ExpressionSet, Resolver, Profile, ScriptSet, FileSet, DocSet, CronJob, Repository and Workspace.
- CronJob installs a cron job.
- ScriptSet places a directory of scripts in `~/.local/bin`. Each script has a one line description in the YAML. vib refuses a script without a description and a description without a script.
- A script is preferred over an alias or a function. A function that changes the current shell cannot become a script.
- FileSet places files at the same path under the home directory. DocSet is a directory of notes that vib never copies to the home directory.
- Repository is a git repository that vib clones when missing and never changes afterwards. Workspace is a factory that vib hands to `forge clone`.
- vib refuses a set whose name equals a resource kind. `vib get notes todo.md` works for a DocSet named notes.
- Commands are `setup`, `uninstall`, `sync`, `diff`, `apply`, `restore`, `edit`, `render`, `get`, `describe`, `grep`, `lint` and `lsp`. `vib get` does the work of `list`. The commands `backup`, `create` and `delete` from the list of 2026-12-23 are not built.
- `vib diff` prints the changed lines exactly like `git diff` with colors. A parameter gives structured JSON output.
- Push on sync is a choice of the user. The check of commit signatures is on by default. Changed on 2026-12-30.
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
- vib applies only commits signed by a key in the local file `allowed_signers`. Only the setting `insecureSkipSignatureVerify` turns the check off. The setting and the keys stay local. Changed on 2026-12-30.
- vib searches for passwords and keys before each commit and each push. The search is a part of the program, so no scanner can be missing. Changed on 2026-12-30.
- A copy has mode 0444 and a script has mode 0555. A FileSet declares `writable: true` for a file that a program writes itself.
- Each copy carries one provenance line that names its source and the command `vib edit`. Each FileSet and ScriptSet declares the comment syntax or `none`.

Language servers, 2026-12-23:

- `rust-lsp-common` holds the message loop, the open documents, YAML parsing with positions, the text position conversion and the generic rules. The crates are lsp-server, gen-lsp-types and granit-parser.
- `lsp.yaml` declares one server. `lsp-rust` reads `lsp.yaml` and writes `zz_generated` files. `lsp-rust` lives in `forge-dev-codegen`.
- Each Neovim plugin has one generated file named `plugin/zz_generated_NAME.lua`.
- The language server of vib runs shellcheck on the exact YAML line and completes names from the profile. The language server of vib warns in a managed copy and offers a jump to the source file.
- The language server of the CV tool reports the linter rules while typing and the page count on save. The repository of the CV tool contains no CV text.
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
- The work continues without waiting for Alexandre. Important design decisions stay with Alexandre and become questions.
- vib core and `forge-ls` get built at the same time.
- A text in YAML is a text. vib refuses the unquoted number `PORT: 8080` where a text is expected and asks for quotes.
- Only the directory of a repository names the namespace of a resource. The key `namespace` in `metadata` is refused.
- A command declares its output formats and its default format. A default always stands under its own key and is never implied.
- `forge-ls` starts a new forge for each question through the port kind `callTool`, and forge ends after the answer. No shared forge gets built.
- This workspace names a released version of `forge-dev-codegen`, so every machine builds the same vib.
- vib reads every repository in the list `repositories` of its config. Each entry names its own profile, and a profile uses only the sets of its own repository. When two profiles define the same name, the last one wins and `vib lint` prints an `info`. The key `defaultNamespace` names the repository for commands without `--namespace`.
- A lint message has the severity `error`, `warning` or `info`. Only an `error` gives exit code 1.
- vib owns only its marked block in the shell file. Every other line of the file belongs to the user.
- The settings of the setup stand in the spec of the `Profile`. The local config holds only what cannot stand in the repository.
- A command declares its tool for agents with the key `mcp`, which holds only `enabled` and `readOnly`. The linter and the compiler refuse a wrong `readOnly`.
- Every method of a controller with a database runs in one transaction.
- The API writes each audit event in the same transaction as the change. An event names a person only by UUID.
- The key `columns` names each column of a table with its place in the resource, for example `metadata.name`.
- A flag may have a short letter, such as `-o` for `--output`.
- A generated controller formats the output of a command and calls one adapter for each format.
- An engine that builds files may also offer other tools for agents.
- The key `x-listen-protocol` with `TCP` or `UDP` marks a setting on which a program listens.
- The key `runArgs` names the start command of a container.
- Every generated server answers health checks.
- One program `e2e-test-runner` plays the end to end cases. Custom code is an engine in Go or Rust. Errors get injected at a port, off by default.
- The commands and tools that report mistakes are named `lint`, never `check`.
- The driver that starts the reconcilers of a Kubernetes operator is `internal/driver/operatordriver`.
- Breaking changes are fine in every repository, because nobody else uses the tools yet. No old name and no compatibility code stays.
- No repository uses an unmaintained library, and all dependencies stay up to date.
- `vib apply -f FILE` handles exactly the one resource in the file. `vib apply` without a file does not exist.
- `vib apply -f FILE` stores the resource and places exactly the files of the resource, after one list and one question.
- `vib sync` makes the whole machine equal to the repository and also commits, fetches and pushes.
- `vib lint` and the language server of vib use `bash -n` for the grammar and shellcheck for risky code.
- Without a network `vib sync` commits, applies the local state, names the failed fetch and push, and ends with an error code.
- An end to end case has steps with `call`, `program`, `input` and `expect`. One case may tell a story over many operations. The coverage counts every declared answer over all cases together.
- A build entry in `forge.yaml` declares a container image. The place of the program comes from the artifact store of forge.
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

Decisions of Alexandre on 2026-12-26:

- Every client in `wiring.yaml` needs the key `timeLimit`. The key has no default value. `lint` and the language server report a missing `timeLimit` as an error. Since the decision of 2026-12-30, the key stands below `adapterPolicy.defaultOperation`.
- The key `openRequests` limits how many requests a generated server works on at the same time.
- Every generated program writes a log line when a limit or a time limit drops, refuses or ends something.
- An open event stream of a generated Rust server needs no thread. The controller returns the generated type `Events<T>`.
- The key `personalData: true` marks a field that contains data about a person.
- The generated programs use the libraries of OpenTelemetry. The key `retention` says how long the platform keeps the data.
- One signing key signs the releases. A key for ML-DSA, a signature that is safe against quantum computers, replaces the present key.
- The public repository `forge-ls` gets created.
- This public workspace lists only public repositories.
- The guides of forge name a fixed version, because `forge@latest` waits for version 1.

Decisions of Alexandre on 2026-12-28:

- The names `replacesSystemCommand`, `shellProgram`, `readFiles`, `removeOtherManagedFiles`, `editFile`, `owner` and `changes.announce` are accepted for `vib sync` and its generators.
- The name of a person stands in an own table. A deletion in the table with the names of persons removes nothing else, and the program still works afterwards.

Decisions of Alexandre on 2026-12-29:

- A controller calls several operations at the same time with `callInParallel`. The key `maxConcurrentCalls` is required and limits the number of calls at the same time.
- The key `adapterPolicy` holds the rules for calls to another server. A client without the key `retries` calls the other server once.
- A generated program refuses a database file that lacks a table of the program. A flag allows the program to create the new tables once.
- The image of the pipeline contains bubblewrap. Test jobs may use bubblewrap with `allowUserNamespaces`.

Decisions of Alexandre on 2026-12-30:

- All work continues in parallel.
- A broken part stops the whole command, and nothing changes. The error names the mistake and the flag `--force`, which continues with the healthy parts.
- The main session of Claude chooses the names of keys and commands. Alexandre sees one list of new names before each release.
- Rule 1. A known standard beats an own form. Error answers follow RFC 9457, log lines are JSON, and a duration may be `1h30m`.
- Rule 2. Every check is strict by default. An exception must be written down.
- Rule 3. The author states every limit that a customer can notice. All other numbers are built in, listed in a generated file and changeable.
- Rule 4. Deleted personal data is really gone, also from old tables and logs.
- Rule 5. No program contains code for old versions and old data.
- betterleaks searches for passwords as a library inside of vib, so nobody installs a second program. The comment `betterleaks:allow` marks a harmless text.
- `vib sync` writes the finished shell code into a file, and the block in the shell file loads this file.
- `vib setup --local-only` is for a repository that exists only on one computer. A missing address without this flag is an error.
- `vib get all --all-namespaces` lists the resources of all repositories. `vib restore COMMIT PATH` brings back an old state as a new commit. `vib apply -f FILE` saves one resource and installs its files.
- The names `gitReadBranch`, `gitReadSkippedFiles`, `failAfter`, `directory`, `shortFlag`, `format: file`, `shownWith`, `readReadableFiles`, `changes.force` and `changes.leave_files_of` are accepted for the generators.
- A circuit breaker stops all calls to a broken server for a while. The breaker opens after a number of failures in a row, after a percentage of failures, or after the first of both.
- A generated file lists the final numbers of each operation, so a review shows each changed number.
- The names `forge-factory security-scan`, `securityScan.ignore`, `publicKeys`, `imageSigningKeySecret` and `registrySigningKeySecret` are accepted.
- `forge-ci apply --stage NAME` runs one stage alone. `forge-ci release --abandon` is accepted too. The key `dependency-lock` goes away, because forge-ci always saves lock files.
