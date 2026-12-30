# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in _foo_(bar|baz)_*) echo y ;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '12 27 default' # _foo_(bar|baz)_*
  '27 27 globbing' # *
  '28 28 reserved-word' # )
  '30 33 builtin' # echo
  '35 35 default' # y
  '37 38 commandseparator' # ;;
  '40 43 reserved-word' # esac
)
