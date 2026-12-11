# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=': foo* bar? *baz qux\?'

expected_region_highlight=(
  "1 1 builtin" # :
  "3 6 default" # foo*
  "6 6 globbing" # *
  "8 11 default" # bar?
  "11 11 globbing" # ?
  "13 16 default" # *baz
  "13 13 globbing" # *
  "18 22 default" # qux\?
)
