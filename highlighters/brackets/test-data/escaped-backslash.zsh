# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsorted=1

ZSH_HIGHLIGHT_STYLES[bracket-level-1]=

# The first backslash escapes the second one, so the parenthesis isn't escaped.
BUFFER='echo \\(x)'

expected_region_highlight=(
  '8 8 bracket-level-1' # (
  '10 10 bracket-level-1' # )
)
