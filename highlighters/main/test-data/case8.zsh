# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $1 in a) : &| ;| b) : & ;& c) : ;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $1
  '9 10 default' # in
  '12 12 default' # a
  '13 13 reserved-word' # )
  '15 15 builtin' # :
  '17 18 commandseparator' # &|
  '20 21 commandseparator' # ;|
  '23 23 default' # b
  '24 24 reserved-word' # )
  '26 26 builtin' # :
  '28 28 commandseparator' # &
  '30 31 commandseparator' # ;&
  '33 33 default' # c
  '34 34 reserved-word' # )
  '36 36 builtin' # :
  '38 39 commandseparator' # ;;
  '41 44 reserved-word' # esac
)
