# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if [[ x ]] (( y )) fi'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 7 default' # x
  '9 10 reserved-word' # ]]
  '12 13 reserved-word' # ((
  '17 18 reserved-word' # ))
  '20 21 unknown-token' # fi
)
