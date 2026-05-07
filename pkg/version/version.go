// Copyright 2026 Your Company
// SPDX-License-Identifier: Apache-2.0

// Package version exposes version metadata for golang_template.
package version

import "github.com/joe5saia/golang_template/internal/buildinfo"

// Version returns the current version string.
func Version() string {
	return buildinfo.Version()
}
