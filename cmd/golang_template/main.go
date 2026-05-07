// Copyright 2026 Your Company
// SPDX-License-Identifier: Apache-2.0

package main

import (
	"fmt"
	"os"

	"github.com/joe5saia/golang_template/pkg/version"
)

func main() {
	if _, err := fmt.Fprintf(os.Stdout, "%s\n", version.Version()); err != nil {
		_, _ = fmt.Fprintf(os.Stderr, "write output: %v\n", err)
		os.Exit(1)
	}
}
