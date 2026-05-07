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
