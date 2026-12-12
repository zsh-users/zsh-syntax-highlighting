# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'function { echo $1 } q'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 10 reserved-word' # {
  '12 15 builtin' # echo
  '17 18 default' # $1
  '20 20 reserved-word' # }
  '22 22 default' # q
)
