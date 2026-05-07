# golang_template

A strict Go repository template using:

- Go modules
- Taskfile instead of Makefile
- `golangci-lint` v2
- `gofmt` and `goimports`
- Strict linting modeled on `chainguard-dev/yam`
- GitHub Actions for lint, test, CodeQL, and releases
- Optional GoReleaser-based binary releases

## Requirements

Install:

- Go version declared in `go.mod`
- Task: https://taskfile.dev
- Git

Optional local tools are installed into `./bin` by Taskfile tasks.

## Quick start

```bash
task bootstrap
task ci
```

## Common commands

List available tasks:

```bash
task --list
```

Run tests:

```bash
task test
```

Run race tests:

```bash
task race
```

Format code:

```bash
task fmt
```

Run strict linting:

```bash
task lint
```

Run the full local CI equivalent:

```bash
task ci
```

## Development workflow

Before opening a pull request, run:

```bash
task test
task fmt
task validate
task lint
task build
```

Or run everything:

```bash
task ci
```

## Formatting

This repository uses:

```bash
gofmt
goimports
```

Formatting is enforced both locally through `task fmt` and in CI through `golangci-lint` formatters.

## Linting

This repository uses a strict `golangci-lint` configuration.

The linter checks for:

- unchecked errors
- contextless HTTP calls
- suspicious shadowing
- security issues
- duplicate code
- excessive complexity
- bad `nolint` directives
- improper logging patterns
- SQL cleanup mistakes
- test hygiene issues
- Unicode and bidirectional text hazards
- formatting drift

## Testing

Run all tests:

```bash
task test
```

Run tests with the race detector:

```bash
task race
```

Run one package:

```bash
go test ./internal/buildinfo
```

Run one test:

```bash
go test -run TestName ./...
```

## Releases

Releases are handled by GoReleaser.

Create a release by pushing a tag:

```bash
git tag v0.1.0
git push origin v0.1.0
```

The release workflow runs on tags matching `v*`.

## Repository conventions

- Replace template placeholders (`github.com/joe5saia/golang_template`, `golang_template`, and `Your Company`) before publishing.
- Use `cmd/<binary>/main.go` for binaries.
- Use `internal/` for private implementation packages.
- Use `pkg/` only for packages intended to be imported by other modules.
- Keep functions small and focused.
- Add tests for new behavior.
- Prefer table-driven tests for multiple cases.
- Do not ignore errors without an explicit, explained reason.
- Do not use blanket `//nolint`.

## License

This template uses the Apache-2.0 license. Update `LICENSE` and file headers as needed for your project.
