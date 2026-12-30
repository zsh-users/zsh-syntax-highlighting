# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in a) if :; then :;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '12 12 default' # a
  '13 13 reserved-word' # )
  '15 16 reserved-word' # if
  '18 18 builtin' # :
  '19 19 commandseparator' # ;
  '21 24 reserved-word' # then
  '26 26 builtin' # :
  '27 28 unknown-token' # ;;
  '30 33 default' # esac
)
