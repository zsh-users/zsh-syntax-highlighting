# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='ls foo'
ZSH_HIGHLIGHT_REGEXP=('(^| )(ls|cd)($| )' 'fg=green')

expected_region_highlight=(
  '1 3 fg=green' # "ls "
)
