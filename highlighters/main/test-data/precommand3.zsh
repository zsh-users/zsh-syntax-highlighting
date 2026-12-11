# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='nice -n10 ls; nice -n 10 ls'

expected_region_highlight=(
  "1 4 precommand" # nice
  "6 9 single-hyphen-option" # -n10
  "11 12 command" # ls
  "13 13 commandseparator" # ;
  "15 18 precommand" # nice
  "20 21 single-hyphen-option" # -n
  "23 24 default" # 10
  "26 27 command" # ls
)
