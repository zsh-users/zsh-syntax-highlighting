# Copyright © 2010-2011 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='id bob | grep java | sort | uniq | tail | head'

expected_region_highlight=(
  "1  2  command" # ps
  "4  6  default" # aux
  "8  8  commandseparator" # |
  "10 13 command" # grep
  "15 18 default" # java
  "20 20 commandseparator" # |
  "22 25 command" # sort
  "27 27 commandseparator" # |
  "29 32 command" # uniq
  "34 34 commandseparator" # |
  "36 39 command" # tail
  "41 41 commandseparator" # |
  "43 46 command" # head
)
