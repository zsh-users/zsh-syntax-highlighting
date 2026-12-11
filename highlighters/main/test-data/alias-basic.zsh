# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias foo="echo hello world"
BUFFER="foo"

expected_region_highlight+=(
  "1 3 alias" # foo
)
