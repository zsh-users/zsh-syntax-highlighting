# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'function a b { echo }'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 10 default' # a
  '12 12 default' # b
  '14 14 reserved-word' # {
  '16 19 builtin' # echo
  '21 21 reserved-word' # }
)
