# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for x\n(: b) echo $x'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # x
  '6 6 commandseparator' # \n
  '7 7 reserved-word' # (
  '8 8 builtin' # :
  '10 10 default' # b
  '11 11 reserved-word' # )
  '13 16 unknown-token' # echo
  '18 19 default' # $x
)
