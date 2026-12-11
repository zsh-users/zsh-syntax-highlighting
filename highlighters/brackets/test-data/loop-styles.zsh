# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsorted=1

ZSH_HIGHLIGHT_STYLES[bracket-level-1]=
ZSH_HIGHLIGHT_STYLES[bracket-level-2]=
ZSH_HIGHLIGHT_STYLES[bracket-level-3]=

BUFFER=': ({[({[(x)]})]})'

expected_region_highlight=(
  "3  3  bracket-level-1"
  "4  4  bracket-level-2"
  "5  5  bracket-level-3"
  "6  6  bracket-level-1"
  "7  7  bracket-level-2"
  "8  8  bracket-level-3"
  "9  9  bracket-level-1"
  "11 11 bracket-level-1"
  "12 12 bracket-level-3"
  "13 13 bracket-level-2"
  "14 14 bracket-level-1"
  "15 15 bracket-level-3"
  "16 16 bracket-level-2"
  "17 17 bracket-level-1"
)
