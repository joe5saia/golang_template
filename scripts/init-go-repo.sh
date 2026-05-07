#!/usr/bin/env bash
set -euo pipefail

# Initialize this template's package layout for a new Go module.
#
# Arguments:
#   module-path   Go module path, for example github.com/joe5saia/your-repo.
#   binary-name   Optional binary name. Defaults to the module path basename.
usage() {
	cat <<'EOF'
Usage:
  ./scripts/init-go-repo.sh <module-path> [binary-name]

Example:
  ./scripts/init-go-repo.sh github.com/joe5saia/your-repo your-repo
EOF
}

if [[ "${1:-}" == "" ]]; then
	usage
	exit 1
fi

readonly module_path="$1"
readonly binary_name="${2:-$(basename -- "${module_path}")}"

mkdir -p \
	".github/workflows" \
	"cmd/${binary_name}" \
	"internal/buildinfo" \
	"pkg/version" \
	"scripts"

if [[ ! -f go.mod ]]; then
	go mod init "${module_path}"
fi

cat >"cmd/${binary_name}/main.go" <<EOF
// Copyright 2026 Your Company
// SPDX-License-Identifier: Apache-2.0

package main

import (
	"fmt"
	"os"

	"${module_path}/pkg/version"
)

func main() {
	if _, err := fmt.Fprintf(os.Stdout, "%s\\n", version.Version()); err != nil {
		_, _ = fmt.Fprintf(os.Stderr, "write output: %v\\n", err)
		os.Exit(1)
	}
}
EOF

cat >"internal/buildinfo/buildinfo.go" <<'EOF'
// Copyright 2026 Your Company
// SPDX-License-Identifier: Apache-2.0

// Package buildinfo contains build-time metadata.
package buildinfo

var (
	version = "dev"
	commit  = "unknown"
	date    = "unknown"
)

// Version returns the build version.
func Version() string {
	return version
}

// Commit returns the build commit.
func Commit() string {
	return commit
}

// Date returns the build date.
func Date() string {
	return date
}
EOF

cat >"pkg/version/version.go" <<EOF
// Copyright 2026 Your Company
// SPDX-License-Identifier: Apache-2.0

// Package version exposes version metadata for ${binary_name}.
package version

import "${module_path}/internal/buildinfo"

// Version returns the current version string.
func Version() string {
	return buildinfo.Version()
}
EOF

cat >"pkg/version/version_test.go" <<'EOF'
// Copyright 2026 Your Company
// SPDX-License-Identifier: Apache-2.0

package version

import "testing"

func TestVersion(t *testing.T) {
	t.Parallel()

	if Version() == "" {
		t.Fatal("Version() returned an empty string")
	}
}
EOF

gofmt -w \
	"cmd/${binary_name}/main.go" \
	"internal/buildinfo/buildinfo.go" \
	"pkg/version/version.go" \
	"pkg/version/version_test.go"

go mod tidy

cat <<EOF
Initialized Go repo layout.

Module: ${module_path}
Binary: ${binary_name}

Next steps:
  1. Replace "golang_template" with "${binary_name}" in README.md, Taskfile.yml, and .goreleaser.yaml.
  2. Replace "github.com/joe5saia/golang_template" with "${module_path}" where it appears.
  3. Replace "Your Company" with the appropriate copyright owner.
  4. Run: task bootstrap
  5. Run: task ci
EOF
