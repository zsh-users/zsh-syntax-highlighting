# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'while (( i < 3 )) { (( i++ )) }'

expected_region_highlight=(
  '1 5 reserved-word' # while
  '7 8 reserved-word' # ((
  '16 17 reserved-word' # ))
  '19 19 reserved-word' # {
  '21 22 reserved-word' # ((
  '28 29 reserved-word' # ))
  '31 31 reserved-word' # }
)
