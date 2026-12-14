# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x\n; in a) echo;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '8 8 commandseparator' # \n
  '9 9 commandseparator' # ;
  '11 12 default' # in
  '14 14 default' # a
  '15 15 reserved-word' # )
  '17 20 builtin' # echo
  '21 22 commandseparator' # ;;
  '24 27 reserved-word' # esac
)
