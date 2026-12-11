# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='>/tmp >/tmp command echo >/tmp foo'

expected_region_highlight=(
  "1  1  redirection" # >
  "2  5  path"       # /tmp
  "7  7  redirection" # >
  "8  11 path"       # /tmp
  "13 19 precommand" # command
  "21 24 builtin"    # echo
  "26 26 redirection" # >
  "27 30 path"       # /tmp
  "32 34 default"    # foo
)
