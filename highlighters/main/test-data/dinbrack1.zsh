# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'[[ foo && bar || baz ]]'

expected_region_highlight=(
  '1 2 reserved-word' # [[
  '4 6 default' # foo
  '8 9 default' # &&
  '11 13 default' # bar
  '15 16 default' # ||
  '18 20 default' # baz
  '22 23 reserved-word' # ]]
)
