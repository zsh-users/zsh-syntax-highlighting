# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias a=:
f() {}

BUFFER='a;f;'

expected_region_highlight=(
  "1 1 alias" # a
  "2 2 commandseparator" # ;
  "3 3 function" # f
  "4 4 commandseparator" # ;
)
