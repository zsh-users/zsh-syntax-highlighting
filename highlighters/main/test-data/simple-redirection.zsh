# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='id bob | grep java'

expected_region_highlight=(
  "1  2  command" # ps
  "4  6  default" # aux
  "8  8  commandseparator" # |
  "10 13 command" # grep
  "15 18 default" # java
)
