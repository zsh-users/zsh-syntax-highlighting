# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias x=''

BUFFER='x echo foo'

expected_region_highlight=(
  '1 1 alias' # x
  '3 6 builtin' # echo
  '8 10 default' # foo
)
