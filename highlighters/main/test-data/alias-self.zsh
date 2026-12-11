# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias echo='echo foo'

BUFFER='echo bar'

expected_region_highlight=(
  '1 4 alias' # echo
  '6 8 default' # bar
)
