# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if [[ -z x ]] { echo a } elif [[ -n x ]]; then echo b; fi'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 8 single-hyphen-option' # -z
  '10 10 default' # x
  '12 13 reserved-word' # ]]
  '15 15 reserved-word' # {
  '17 20 builtin' # echo
  '22 22 default' # a
  '24 24 reserved-word' # }
  '26 29 reserved-word' # elif
  '31 32 reserved-word' # [[
  '34 35 single-hyphen-option' # -n
  '37 37 default' # x
  '39 40 reserved-word' # ]]
  '41 41 commandseparator' # ;
  '43 46 reserved-word' # then
  '48 51 builtin' # echo
  '53 53 default' # b
  '54 54 commandseparator' # ;
  '56 57 reserved-word' # fi
)
