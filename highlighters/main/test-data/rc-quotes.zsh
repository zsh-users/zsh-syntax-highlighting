# Copyright © 2017 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt RC_QUOTES

BUFFER=": 'foo''bar'baz"

expected_region_highlight=(
  "1 1 builtin" # :
  "3 15 default" # 'foo''bar'baz
  "3 12 single-quoted-argument" # 'foo''bar'
  "7 8 rc-quote" # ''
)
