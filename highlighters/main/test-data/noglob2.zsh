# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='noglob echo *; echo *'

expected_region_highlight=(
  "1 6 precommand" # noglob
  "8 11 builtin" # echo
  "13 13 default" # *
  "14 14 commandseparator" # ;
  "16 19 builtin" # echo
  "21 21 default" # *
  "21 21 globbing" # *
)
