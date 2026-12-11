# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='A=1; echo hello world'

expected_region_highlight=(
  "1 3 assign" # A=1
  "3 3 default" # 1
  "4 4 commandseparator" # ;
  "6 9 builtin" # echo
  "11 15 default" # hello
  "17 21 default" # world
)
