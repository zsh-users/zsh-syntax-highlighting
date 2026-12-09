# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if :; then function f { : } fi'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 4 builtin' # :
  '5 5 commandseparator' # ;
  '7 10 reserved-word' # then
  '12 19 reserved-word' # function
  '21 21 default' # f
  '23 23 reserved-word' # {
  '25 25 builtin' # :
  '27 27 reserved-word' # }
  '29 30 reserved-word' # fi
)
