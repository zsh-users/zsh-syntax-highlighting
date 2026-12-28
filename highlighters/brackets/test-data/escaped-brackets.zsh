# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsorted=1

ZSH_HIGHLIGHT_STYLES[bracket-level-1]=
ZSH_HIGHLIGHT_STYLES[bracket-level-2]=
ZSH_HIGHLIGHT_STYLES[bracket-level-3]=

BUFFER='if [[ "\]" =~ "[\)\}\]]" ]]; then echo true; fi'

expected_region_highlight=(
  '4 4 bracket-level-1' # [
  '5 5 bracket-level-2' # [
  '16 16 bracket-level-3' # [
  '23 23 bracket-level-3' # ]
  '26 26 bracket-level-2' # ]
  '27 27 bracket-level-1' # ]
)
