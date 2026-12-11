# Copyright © 2017 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'foo=bar [[ -n foo ]]'

expected_region_highlight=(
  '1 7 assign' # foo=bar
  '5 7 default' # bar
  '9 10 unknown-token' # [[
  '12 13 single-hyphen-option' # -n
  '15 17 default' # foo
  '19 20 reserved-word' # ]]
)
