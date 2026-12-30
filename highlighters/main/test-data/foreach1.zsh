# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'foreach x (a b c)\n  echo $x\nend'

expected_region_highlight=(
  '1 7 reserved-word' # foreach
  '9 9 default' # x
  '11 11 reserved-word' # (
  '12 12 default' # a
  '14 14 default' # b
  '16 16 default' # c
  '17 17 reserved-word' # )
  '18 18 commandseparator' # \n
  '21 24 builtin' # echo
  '26 27 default' # $x
  '28 28 commandseparator' # \n
  '29 31 reserved-word' # end
)
