# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for x (a b) { echo $x }'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # x
  '7 7 reserved-word' # (
  '8 8 default' # a
  '10 10 default' # b
  '11 11 reserved-word' # )
  '13 13 reserved-word' # {
  '15 18 builtin' # echo
  '20 21 default' # $x
  '23 23 reserved-word' # }
)
