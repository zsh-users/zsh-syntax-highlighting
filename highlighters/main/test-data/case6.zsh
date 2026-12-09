# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in;; a) echo a;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '11 12 unknown-token' # ;;
  '14 14 default' # a
  '15 15 reserved-word' # )
  '17 20 builtin' # echo
  '22 22 default' # a
  '23 24 commandseparator' # ;;
  '26 29 reserved-word' # esac
)
