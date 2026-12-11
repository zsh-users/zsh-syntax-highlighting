# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias x=\>
BUFFER='x foo echo bar'

expected_region_highlight=(
  '1 1 alias' # x
  '3 5 default' # foo
  '7 10 builtin' # echo
  '12 14 default' # bar
)
