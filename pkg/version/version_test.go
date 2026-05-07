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
