# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsorted=1

ZSH_HIGHLIGHT_STYLES[bracket-level-1]=
ZSH_HIGHLIGHT_STYLES[bracket-level-2]=
ZSH_HIGHLIGHT_STYLES[bracket-level-3]=

BUFFER='echo $(echo ${(z)array})'

expected_region_highlight=(
  "7  7  bracket-level-1" # (
  "14 14 bracket-level-2" # {
  "15 15 bracket-level-3" # (
  "17 17 bracket-level-3" # )
  "23 23 bracket-level-2" # }
  "24 24 bracket-level-1" # )
)
