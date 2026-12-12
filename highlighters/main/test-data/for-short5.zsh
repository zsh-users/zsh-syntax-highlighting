# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for x (\n  a\n  b\n) echo $x'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # x
  '7 7 reserved-word' # (
  '8 8 commandseparator' # \n
  '11 11 default' # a
  '12 12 commandseparator' # \n
  '15 15 default' # b
  '16 16 commandseparator' # \n
  '17 17 reserved-word' # )
  '19 22 builtin' # echo
  '24 25 default' # $x
)
