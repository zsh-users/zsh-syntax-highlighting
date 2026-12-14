# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in\n  a|b)\n    :\n    ;;\nesac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '11 11 commandseparator' # \n
  '14 14 default' # a
  '15 15 reserved-word' # |
  '16 16 default' # b
  '17 17 reserved-word' # )
  '18 18 commandseparator' # \n
  '23 23 builtin' # :
  '24 24 commandseparator' # \n
  '29 30 commandseparator' # ;;
  '31 31 commandseparator' # \n
  '32 35 reserved-word' # esac
)
