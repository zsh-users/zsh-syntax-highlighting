# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias -g foo=bar

BUFFER=$'foo foo'

expected_region_highlight=(
  '1 3 global-alias' # foo
  '5 7 global-alias' # foo
)
