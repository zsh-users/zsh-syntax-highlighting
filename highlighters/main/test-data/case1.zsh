# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in a) echo a ;| *) echo all ;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '12 12 default' # a
  '13 13 reserved-word' # )
  '15 18 builtin' # echo
  '20 20 default' # a
  '22 23 commandseparator' # ;|
  '25 25 default' # *
  '25 25 globbing' # *
  '26 26 reserved-word' # )
  '28 31 builtin' # echo
  '33 35 default' # all
  '37 38 commandseparator' # ;;
  '40 43 reserved-word' # esac
)
