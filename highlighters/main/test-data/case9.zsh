# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $1 in a) : &;| b) : ;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $1
  '9 10 default' # in
  '12 12 default' # a
  '13 13 reserved-word' # )
  '15 15 builtin' # :
  '17 17 commandseparator' # &
  '18 19 commandseparator' # ;|
  '21 21 default' # b
  '22 22 reserved-word' # )
  '24 24 builtin' # :
  '26 27 commandseparator' # ;;
  '29 32 reserved-word' # esac
)
