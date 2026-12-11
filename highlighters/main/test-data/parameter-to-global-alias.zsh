# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

if type global_alias >/dev/null; then
  skip_test="Test is written on the assumption that 'global_alias' is not a valid command name, but that assumption does not hold"
  return 0
fi
alias -g global_alias=y
local s=global_alias

BUFFER=$'$s'

expected_region_highlight=(
  '1 2 unknown-token' # $s
)
