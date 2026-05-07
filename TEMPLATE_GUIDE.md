# Strict Go Repository Template Guide

This repository is a ready-to-use template for strict Go projects.

## Initialize from this template

1. Unzip the archive.
2. Rename the directory.
3. Update module and binary names:

```bash
go mod edit -module github.com/joe5saia/your-repo
grep -R "github.com/joe5saia/golang_template\|golang_template\|Your Company" -n .
```

4. Update the matching values.
5. Run:

```bash
task bootstrap
task fmt
task ci
```

## Included files

- `Taskfile.yml`: task runner configuration
- `.golangci.yaml`: strict lint configuration
- `.github/workflows/lint.yaml`: lint CI
- `.github/workflows/test.yaml`: build/test/race CI
- `.github/workflows/codeql.yaml`: CodeQL CI
- `.github/workflows/release.yaml`: GoReleaser CI
- `.github/dependabot.yml`: dependency update automation
- `.goreleaser.yaml`: release configuration
- `.gitignore`: Go-focused ignore rules for local tools and build output
- `LICENSE`: Apache-2.0 license text
- `scripts/init-go-repo.sh`: package layout bootstrap script
