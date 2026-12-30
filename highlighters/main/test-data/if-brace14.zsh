# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if [[ x ]] { : } else { : } fi'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 7 default' # x
  '9 10 reserved-word' # ]]
  '12 12 reserved-word' # {
  '14 14 builtin' # :
  '16 16 reserved-word' # }
  '18 21 reserved-word' # else
  '23 23 reserved-word' # {
  '25 25 builtin' # :
  '27 27 reserved-word' # }
  '29 30 unknown-token' # fi
)
