# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if :; then case $x in a) :;; esac fi'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 4 builtin' # :
  '5 5 commandseparator' # ;
  '7 10 reserved-word' # then
  '12 15 reserved-word' # case
  '17 18 default' # $x
  '20 21 default' # in
  '23 23 default' # a
  '24 24 reserved-word' # )
  '26 26 builtin' # :
  '27 28 commandseparator' # ;;
  '30 33 reserved-word' # esac
  '35 36 reserved-word' # fi
)
