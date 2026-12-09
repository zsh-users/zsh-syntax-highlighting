# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if (( x > 1 )) { echo big }'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # ((
  '13 14 reserved-word' # ))
  '16 16 reserved-word' # {
  '18 21 builtin' # echo
  '23 25 default' # big
  '27 27 reserved-word' # }
)
