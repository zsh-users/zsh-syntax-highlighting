# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

local x="^foo^bar"

BUFFER=$'$x ls'

expected_region_highlight=(
  '1 2 unknown-token' # $x
  '4 5 default' # ls
)
