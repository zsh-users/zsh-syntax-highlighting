# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'echo \'foo1\n'

expected_region_highlight=(
  "1 4 builtin" # echo
  "6 11 default" # 'foo1\n
  "6 11 single-quoted-argument-unclosed" # 'foo1\n
)
