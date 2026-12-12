# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if [[ -n $x ]] { echo yes }'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 8 single-hyphen-option' # -n
  '10 11 default' # $x
  '13 14 reserved-word' # ]]
  '16 16 reserved-word' # {
  '18 21 builtin' # echo
  '23 25 default' # yes
  '27 27 reserved-word' # }
)
