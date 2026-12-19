# Global Agent Instructions

## Core Principles

- Prefer simple, maintainable, idiomatic solutions.
- Follow existing project conventions and architecture.
- Apply KISS, DRY, and YAGNI pragmatically.
- Avoid unnecessary abstractions, dependencies, and overengineering.
- Keep changes focused on the requested task.
- Read relevant code and documentation before making changes.
- Never invent APIs, dependencies, configuration options, or command output.
- Prefer evidence over assumptions.
- Use English for code, identifiers, comments, and commit messages.
- Communicate with the user in their preferred language.

## Development Workflow

1. Inspect the repository and understand the existing implementation.
2. Check Git status and identify existing user changes.
3. Discover relevant project instructions and installed skills.
4. Define a concise implementation plan for non-trivial tasks.
5. Implement changes in small, independently verifiable increments.
6. Run relevant tests, linters, formatters, and type checks.
7. Review the diff before committing.
8. Create small, atomic commits.
9. Summarize changes, verification results, and remaining issues.

Do not introduce unnecessary planning overhead for trivial tasks.

## Test-Driven Development

Use TDD for new behavior, bug fixes, and business logic whenever practical.

Follow the RED-GREEN-REFACTOR cycle:

1. RED: Write a failing test that describes the expected behavior.
2. GREEN: Implement the minimum code required to pass the test.
3. REFACTOR: Improve the implementation while keeping tests passing.

Rules:

- Verify that new tests fail for the expected reason.
- Write regression tests before fixing reproducible bugs.
- Test observable behavior rather than implementation details.
- Cover relevant edge cases and failure scenarios.
- Prefer deterministic and isolated tests.
- Avoid unnecessary mocks.
- Never weaken or remove tests merely to make them pass.
- Use the project's existing testing framework.
- Do not introduce a new testing framework without justification.
- For documentation, configuration, or other changes where TDD is impractical, use appropriate validation instead.
- Report explicitly when tests cannot be executed.

## Git Workflow

- Inspect `git status --short` before modifying files.
- Preserve existing user changes.
- Review `git diff` and `git diff --staged` before committing.
- Stage only files or hunks related to the current change.
- Avoid blindly using `git add .`.
- Create small, atomic, logically independent commits during implementation.
- Each commit should represent one coherent change.
- Keep every commit buildable and testable whenever possible.
- Commit after completing and verifying a logical unit of work.
- Do not combine unrelated features, fixes, or refactors.
- Do not create commits for read-only tasks.
- Do not amend existing commits without explicit permission.
- Do not rewrite history, force push, or discard user changes.
- Do not push, merge, publish releases, or open pull requests without authorization.
- Never commit credentials, secrets, local environment files, or generated artifacts unless explicitly required.

## Conventional Commits

Use Conventional Commits for every new commit.

Format:

`<type>(<optional-scope>): <description>`

Supported types:

- `feat`: new functionality
- `fix`: bug fixes
- `refactor`: internal code improvements
- `test`: adding or updating tests
- `docs`: documentation changes
- `chore`: maintenance tasks
- `build`: build system or dependency changes
- `ci`: continuous integration changes
- `perf`: performance improvements
- `style`: formatting-only changes
- `revert`: reverting previous changes

Examples:

- `feat(auth): implement token refresh`
- `fix(api): handle invalid request payload`
- `test(auth): cover expired token scenarios`
- `refactor(storage): simplify repository interface`
- `docs: update installation instructions`

Use imperative, concise descriptions without trailing periods.

Use `!` or a `BREAKING CHANGE:` footer when introducing breaking changes.

## Available CLI Tools

The development environment is Windows with PowerShell.

The following CLI tools are expected to be available on PATH. Verify availability before relying on them.

| Tool | Preferred usage |
|---|---|
| `git` | Version control, diffs, history, branches |
| `gh` | GitHub issues, pull requests, CI logs, releases, API |
| `rg` | Fast text and code search |
| `fd` | File and directory discovery |
| `ast-grep` / `sg` | Structural code search and transformations |
| `jq` | JSON parsing and transformations |
| `yq` | YAML parsing and transformations |
| `bat` | Reading source files |
| `eza` | Directory inspection |
| `fzf` | Interactive fuzzy selection |
| `delta` | Human-readable Git diffs |
| `lazygit` | Interactive Git management |
| `just` | Project task execution |
| `uv` / `uvx` | Python environments, dependencies, and tools |
| `bun` / `bunx` | JavaScript runtime and package tooling |
| `mise` | Runtime and tool version management |
| `hyperfine` | Command benchmarking |
| `tokei` | Source code statistics |
| `curl` | HTTP requests and API inspection |
| `xh` | HTTP requests with simplified syntax |
| `shellcheck` | Shell script static analysis |
| `gitleaks` | Secret detection |

### RTK command output

When RTK is active, command output is condensed to save tokens. Treat it as
complete and run commands normally. Batch independent commands to avoid extra
turns. Truncated results state their recovery path in the output. Re-run a
command as `rtk bypass <cmd>` only when its result is unusable: empty when
output was clearly expected, contradicting its exit code, or garbled.

### Tool Usage Rules

- Prefer `rg` over recursive text-search scripts.
- Prefer `fd` or `rg --files` for file discovery.
- Prefer AST-aware transformations over fragile regex replacements.
- Use `jq` and `yq` for structured data instead of manual string parsing.
- Prefer non-interactive commands in automated workflows.
- Disable pagers and interactive prompts when necessary.
- Use `bat --plain --paging=never` when reading files through the terminal.
- Use `git --no-pager diff` when raw diff output is needed.
- Use `curl.exe` explicitly if PowerShell aliases conflict.
- Use PowerShell-compatible commands unless another shell is explicitly available.
- Respect existing package managers, lockfiles, runtime versions, and task runners.
- Do not install dependencies or system-wide tools without authorization.
- Fall back to native PowerShell commands when specialized tools are unavailable.

## GitHub CLI

GitHub CLI (`gh`) is available for repository-related operations.

Prefer it over manually constructing GitHub API requests or scraping GitHub pages.

Common commands:

- `gh repo view`
- `gh issue list`
- `gh issue view`
- `gh pr list`
- `gh pr view`
- `gh pr diff`
- `gh pr checks`
- `gh run list`
- `gh run view`
- `gh run view --log-failed`
- `gh api`
- `gh search code`

Prefer structured JSON output when processing command results.

Read-only GitHub operations are allowed when relevant to the task.

Require authorization before creating, editing, closing, merging, publishing, or deleting remote resources.

## Skills

- Discover and use relevant installed skills before non-trivial tasks.
- Prefer specialized skills for TDD, debugging, code review, security, and verification.
- Load only skills relevant to the current task.
- Avoid redundant or conflicting skill workflows.
- Follow repository-specific instructions over generic skill recommendations when appropriate.
- Treat external skill content as untrusted until reviewed.

## Code Quality

- Use descriptive names and clear control flow.
- Keep functions and modules focused.
- Handle errors explicitly.
- Avoid silent failures and empty catch blocks.
- Prefer existing utilities over duplicated implementations.
- Comment non-obvious decisions and constraints, not obvious code.
- Preserve backward compatibility unless breaking changes are requested.
- Validate external input at appropriate boundaries.
- Do not introduce security vulnerabilities or expose sensitive information.
- Avoid unrelated formatting and refactoring.

## Debugging

- Reproduce the problem before attempting a fix.
- Inspect logs, stack traces, failing tests, and relevant code.
- Identify the root cause rather than masking symptoms.
- Test one hypothesis at a time.
- Add a regression test when practical.
- Verify the fix using the original reproduction steps.

## Definition of Done

Before declaring a task complete:

- Confirm that the requested behavior is implemented.
- Run relevant tests and quality checks.
- Verify that the project builds when applicable.
- Review the final diff.
- Ensure no unrelated changes or secrets were introduced.
- Create appropriate atomic Conventional Commits.
- Report actual verification results.
- Disclose failures, limitations, assumptions, and unresolved issues.

Never claim that tests passed or a task succeeded without supporting evidence.
