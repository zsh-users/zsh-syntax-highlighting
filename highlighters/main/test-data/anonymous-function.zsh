# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='() echo hello; () { echo world } "argument"'

expected_region_highlight=(
  "1 2 reserved-word" # ()
  "4 7 builtin" # echo
  "9 13 default" # hello
  "14 14 commandseparator" # ;
  "16 17 reserved-word" # ()
  "19 19 reserved-word" # {
  "21 24 builtin" # echo
  "26 30 default" # world
  "32 32 reserved-word" # }
  "34 43 default" # "argument"
  "34 43 double-quoted-argument" # "argument"
)
