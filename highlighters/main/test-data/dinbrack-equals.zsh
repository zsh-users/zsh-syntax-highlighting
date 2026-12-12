# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'[[ $x == 1 && $y =~ ^a ]]'

expected_region_highlight=(
  '1 2 reserved-word' # [[
  '4 5 default' # $x
  '7 8 default' # ==
  '10 10 default' # 1
  '12 13 default' # &&
  '15 16 default' # $y
  '18 19 default' # =~
  '21 22 default' # ^a
  '24 25 reserved-word' # ]]
)
