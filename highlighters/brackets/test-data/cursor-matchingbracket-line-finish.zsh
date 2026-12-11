# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

WIDGET=zle-line-finish

BUFFER=': $foo[bar]'
CURSOR=6 # cursor is zero-based

expected_region_highlight=(
)
