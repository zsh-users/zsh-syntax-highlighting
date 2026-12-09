# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in <->) echo number ;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '12 14 default' # <->
  '12 14 globbing' # <->
  '15 15 reserved-word' # )
  '17 20 builtin' # echo
  '22 27 default' # number
  '29 30 commandseparator' # ;;
  '32 35 reserved-word' # esac
)
