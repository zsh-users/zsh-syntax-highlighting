# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias x='echo && ls; >'

BUFFER='x file echo'

expected_region_highlight=(
  '1 1 alias' # x
  '3 6 default' # file
  '8 11 builtin' # echo
)
