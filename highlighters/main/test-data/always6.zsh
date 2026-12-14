# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'{ : } always > /dev/null { : }'

expected_region_highlight=(
  '1 1 reserved-word' # {
  '3 3 builtin' # :
  '5 5 reserved-word' # }
  '7 12 reserved-word' # always
  '14 14 unknown-token' # >
  '16 24 path' # /dev/null
  '26 26 reserved-word' # {
  '28 28 builtin' # :
  '30 30 reserved-word' # }
)
