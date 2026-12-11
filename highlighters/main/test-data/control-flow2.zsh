# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='repeat 42; do ls; done'

expected_region_highlight+=(
  "1 6 reserved-word" # repeat
  "8 9 default" # 42
  "10 10 commandseparator" # ;
  "12 13 reserved-word" # do
  "15 16 command" # ls
  "17 17 commandseparator" # ;
  "19 22 reserved-word" # done
)
