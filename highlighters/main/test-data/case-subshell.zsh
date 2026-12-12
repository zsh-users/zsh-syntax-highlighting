# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in a) (:);; (b) (:);; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '12 12 default' # a
  '13 13 reserved-word' # )
  '15 15 reserved-word' # (
  '16 16 builtin' # :
  '17 17 reserved-word' # )
  '18 19 commandseparator' # ;;
  '21 21 reserved-word' # (
  '22 22 default' # b
  '23 23 reserved-word' # )
  '25 25 reserved-word' # (
  '26 26 builtin' # :
  '27 27 reserved-word' # )
  '28 29 commandseparator' # ;;
  '31 34 reserved-word' # esac
)
