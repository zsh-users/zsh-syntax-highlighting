# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if [[ -n x ]] { echo a }\nfi'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 8 single-hyphen-option' # -n
  '10 10 default' # x
  '12 13 reserved-word' # ]]
  '15 15 reserved-word' # {
  '17 20 builtin' # echo
  '22 22 default' # a
  '24 24 reserved-word' # }
  '25 25 commandseparator' # \n
  '26 27 unknown-token' # fi
)
