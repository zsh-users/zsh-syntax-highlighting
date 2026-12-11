# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias ls=tmp tmp='command ls'

BUFFER='ls'

expected_region_highlight=(
  "1 2 alias" # ls
)
