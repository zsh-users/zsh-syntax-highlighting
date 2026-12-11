# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

PREBUFFER=$'echo foo; echo bar\n\n\n'
BUFFER=' echo baz; echo qux'

expected_region_highlight=(
  "2 5 builtin" # echo
  "7 9 default" # baz
  "10 10 commandseparator" # semicolon
  "12 15 builtin" # echo
  "17 19 default" # qux
)
