# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for x y (a b) echo'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # x
  '7 7 default' # y
  '9 13 default' # (a b)
  '9 9 reserved-word' # (
  '13 13 reserved-word' # )
  '15 18 builtin' # echo
)
