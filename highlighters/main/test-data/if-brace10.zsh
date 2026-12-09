# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if [[ x ]] { echo } && echo'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 7 default' # x
  '9 10 reserved-word' # ]]
  '12 12 reserved-word' # {
  '14 17 builtin' # echo
  '19 19 reserved-word' # }
  '21 22 unknown-token' # &&
  '24 27 builtin' # echo
)
