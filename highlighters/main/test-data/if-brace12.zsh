# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if ( true ) { echo }'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 4 reserved-word' # (
  '6 9 builtin' # true
  '11 11 reserved-word' # )
  '13 13 reserved-word' # {
  '15 18 builtin' # echo
  '20 20 reserved-word' # }
)
