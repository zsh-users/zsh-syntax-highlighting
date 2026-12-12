# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'() { [[ -n $1 ]] x }'

expected_region_highlight=(
  '1 2 reserved-word' # ()
  '4 4 reserved-word' # {
  '6 7 reserved-word' # [[
  '9 10 single-hyphen-option' # -n
  '12 13 default' # $1
  '15 16 reserved-word' # ]]
  '18 18 unknown-token' # x
  '20 20 reserved-word' # }
)
