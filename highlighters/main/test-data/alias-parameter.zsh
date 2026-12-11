# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias '$foo'='echo alias'
local foo; foo=(echo param)

BUFFER='$foo'

expected_region_highlight=(
  '1 4 alias' # $foo
)
