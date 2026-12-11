# Copyright © 2021 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt sh_word_split
local foo='echo foo'

BUFFER='$foo'

expected_region_highlight=(
  '1 4 builtin' # $foo
)
