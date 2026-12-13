# Copyright © 2017 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='print <-> x<->y <foo2-3>'

expected_region_highlight=(
  '1 5 builtin' # print
  '7 9 default' # <->
  '7 9 globbing' # <->
  '11 15 default' # x<->y
  '12 14 globbing' # <->
  '17 17 redirection' # <
  '18 23 unknown-token' # foo2-3 (the filename)
  '24 24 redirection' # >
)
