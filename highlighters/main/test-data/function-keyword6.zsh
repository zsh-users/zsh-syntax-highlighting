# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'function -T f() { : }'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 11 single-hyphen-option' # -T
  '13 13 default' # f
  '14 15 reserved-word' # ()
  '17 17 reserved-word' # {
  '19 19 builtin' # :
  '21 21 reserved-word' # }
)
