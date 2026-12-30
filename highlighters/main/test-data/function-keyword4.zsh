# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'function { echo } a > /dev/null'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 10 reserved-word' # {
  '12 15 builtin' # echo
  '17 17 reserved-word' # }
  '19 19 default' # a
  '21 21 redirection' # >
  '23 31 path' # /dev/null
)
