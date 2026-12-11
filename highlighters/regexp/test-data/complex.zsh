# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

ZSH_HIGHLIGHT_REGEXP+=('[0-9\+\-]+' 'fg=white,bold,bg=red')

BUFFER='echo 1+9-3 7+2'

expected_region_highlight=(
  "6 10 fg=white,bold,bg=red"
  "12 14 fg=white,bold,bg=red"
)
