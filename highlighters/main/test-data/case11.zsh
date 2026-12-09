# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in (a|b) :;; (c) :;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '12 16 default' # (a|b)
  '12 12 reserved-word' # (
  '16 16 reserved-word' # )
  '18 18 builtin' # :
  '19 20 commandseparator' # ;;
  '22 22 reserved-word' # (
  '23 23 default' # c
  '24 24 reserved-word' # )
  '26 26 builtin' # :
  '27 28 commandseparator' # ;;
  '30 33 reserved-word' # esac
)
