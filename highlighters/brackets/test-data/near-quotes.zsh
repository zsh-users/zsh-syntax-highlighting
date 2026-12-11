# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsorted=1

ZSH_HIGHLIGHT_STYLES[bracket-level-1]=
ZSH_HIGHLIGHT_STYLES[bracket-level-2]=

BUFFER=': {"{x}"}'

expected_region_highlight=(
  "3 3 bracket-level-1"
  "5 5 bracket-level-2"
  "7 7 bracket-level-2"
  "9 9 bracket-level-1"
)
