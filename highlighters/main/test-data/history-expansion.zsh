# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='!foo bar !baz ! ; !'

expected_region_highlight=(
  "1 4 history-expansion" # !foo
  "6 8 default" # bar
  "10 13 history-expansion" # !baz
  "15 15 default" # !
  "17 17 commandseparator" # ;
  "19 19 reserved-word" # !
)
