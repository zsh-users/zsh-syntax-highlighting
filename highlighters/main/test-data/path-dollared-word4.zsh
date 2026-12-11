# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# This tests for a regression during development of issue #328: an interim version
# of that branch failed that test with "Bail out! output on stderr".
BUFFER='${'

expected_region_highlight=(
  "1 2 unknown-token" # ${
)
