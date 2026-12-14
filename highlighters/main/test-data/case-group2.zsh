# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case x in\n(a|b)c) :;;\n(a)) :;;\n(b) :;;\nesac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 6 default' # x
  '8 9 default' # in
  '10 10 commandseparator' # \n
  '11 11 reserved-word' # (
  '12 12 default' # a
  '13 13 reserved-word' # |
  '14 14 default' # b
  '15 15 reserved-word' # )
  '16 16 default' # c
  '17 17 reserved-word' # )
  '19 19 builtin' # :
  '20 21 commandseparator' # ;;
  '22 22 commandseparator' # \n
  '23 23 reserved-word' # (
  '24 24 default' # a
  '25 25 reserved-word' # )
  '26 26 reserved-word' # )
  '28 28 builtin' # :
  '29 30 commandseparator' # ;;
  '31 31 commandseparator' # \n
  '32 32 reserved-word' # (
  '33 33 default' # b
  '34 34 reserved-word' # )
  '36 36 builtin' # :
  '37 38 commandseparator' # ;;
  '39 39 commandseparator' # \n
  '40 43 reserved-word' # esac
)
