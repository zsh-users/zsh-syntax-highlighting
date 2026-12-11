# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsorted=1

ZSH_HIGHLIGHT_STYLES[bracket-level-1]=

BUFFER='echo {x})'

expected_region_highlight=(
  "6  6  bracket-level-1" # {
  "8  8  bracket-level-1" # }
  "9  9 bracket-error" # )
)
