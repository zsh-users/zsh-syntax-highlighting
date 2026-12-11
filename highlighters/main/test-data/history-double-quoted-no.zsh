# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='echo "foo != bar !{baz}"'

expected_region_highlight=(
  '1 4 builtin' # echo
  '6 24 default' # "foo != bar !{baz}"
  '6 24 double-quoted-argument' # "foo != bar !{baz}" - no history expansions
)
