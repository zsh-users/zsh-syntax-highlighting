# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsorted=1

ZSH_HIGHLIGHT_STYLES[bracket-level-1]='fg=blue'
ZSH_HIGHLIGHT_STYLES[bracket-level-2]='fg=green'
ZSH_HIGHLIGHT_STYLES[bracket-level-8]='fg=214'
ZSH_HIGHLIGHT_STYLES[bracket-level-9]=

BUFFER='(((((((((x)))))))))'
CURSOR=9

expected_region_highlight=(
  "1  1  bracket-level-1"
  "2  2  bracket-level-2"
  "3  3  bracket-level-1"
  "4  4  bracket-level-2"
  "5  5  bracket-level-1"
  "6  6  bracket-level-2"
  "7  7  bracket-level-1"
  "8  8  bracket-level-8"
  "9  9  bracket-level-9"
  "11 11 bracket-level-9"
  "12 12 bracket-level-8"
  "13 13 bracket-level-1"
  "14 14 bracket-level-2"
  "15 15 bracket-level-1"
  "16 16 bracket-level-2"
  "17 17 bracket-level-1"
  "18 18 bracket-level-2"
  "19 19 bracket-level-1"
)
