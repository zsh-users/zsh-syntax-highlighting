# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsetopt shortloops

BUFFER=$'if [[ x ]] { echo yes }'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 7 default' # x
  '9 10 reserved-word' # ]]
  '12 12 reserved-word' # {
  '14 17 builtin' # echo
  '19 21 default' # yes
  '23 23 reserved-word' # }
)
