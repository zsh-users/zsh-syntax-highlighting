# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias cat='cat | cat'

BUFFER='cat'

expected_region_highlight=(
  '1 3 alias' # cat
)
