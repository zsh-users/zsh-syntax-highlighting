# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'until [[ -n $x ]] { x=1 }'

expected_region_highlight=(
  '1 5 reserved-word' # until
  '7 8 reserved-word' # [[
  '10 11 single-hyphen-option' # -n
  '13 14 default' # $x
  '16 17 reserved-word' # ]]
  '19 19 reserved-word' # {
  '21 23 assign' # x=1
  '23 23 default' # 1
  '25 25 reserved-word' # }
)
