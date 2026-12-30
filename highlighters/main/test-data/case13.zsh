# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in |a) :;; a|) :;; a||b) :;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '12 12 reserved-word' # |
  '13 13 default' # a
  '14 14 reserved-word' # )
  '16 16 builtin' # :
  '17 18 commandseparator' # ;;
  '20 20 default' # a
  '21 21 reserved-word' # |
  '22 22 reserved-word' # )
  '24 24 builtin' # :
  '25 26 commandseparator' # ;;
  '28 28 default' # a
  '29 30 reserved-word' # ||
  '31 31 default' # b
  '32 32 reserved-word' # )
  '34 34 builtin' # :
  '35 36 commandseparator' # ;;
  '38 41 reserved-word' # esac
)
