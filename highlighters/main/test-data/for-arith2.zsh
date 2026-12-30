# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for ((;;)) { : }'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 6 reserved-word' # ((
  '9 10 reserved-word' # ))
  '12 12 reserved-word' # {
  '14 14 builtin' # :
  '16 16 reserved-word' # }
)
