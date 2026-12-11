# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

sudo(){}

# Tests three codepaths:
# * -i  (no argument)
# * -C3 (pasted argument)
# * -u otheruser (non-pasted argument)
BUFFER='sudo -C3 -u otheruser -i ls /; sudo ; sudo -u ; sudo notacommand'

expected_region_highlight=(
  "1 4 precommand" # sudo
  "6 8 single-hyphen-option" # -C3
  "10 11 single-hyphen-option" # -u
  "13 21 default" # otheruser
  "23 24 single-hyphen-option" # -i
  "26 27 command" # ls
  "29 29 path" # /
  "30 30 commandseparator" # ;
  "32 35 precommand" # sudo
  "37 37 unknown-token" # ;, error because empty command
  "39 42 precommand" # sudo
  "44 45 single-hyphen-option" # -u
  "47 47 unknown-token" # ;, error because incomplete command
  "49 52 precommand" # sudo
  "54 64 unknown-token" # notacommand - doesn't falls back to "not a command word" codepath
)
