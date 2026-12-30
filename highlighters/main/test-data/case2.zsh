# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x { a) echo a ;; *) echo other ;; }'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 9 reserved-word' # {
  '11 11 default' # a
  '12 12 reserved-word' # )
  '14 17 builtin' # echo
  '19 19 default' # a
  '21 22 commandseparator' # ;;
  '24 24 default' # *
  '24 24 globbing' # *
  '25 25 reserved-word' # )
  '27 30 builtin' # echo
  '32 36 default' # other
  '38 39 commandseparator' # ;;
  '41 41 reserved-word' # }
)
