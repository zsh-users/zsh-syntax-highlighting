# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

sudo(){}

BUFFER='sudo -u >/tmp otheruser ls; sudo ls; sudo -i ls'

expected_region_highlight=(
  "1 4 precommand" # sudo
  "6 7 single-hyphen-option" # -u
  "9 9 redirection" # >
  "10 13 path" # /tmp
  "15 23 default" # otheruser
  "25 26 command" # ls
  "27 27 commandseparator" # ;
  "29 32 precommand" # sudo
  "34 35 command" # ls
  "36 36 commandseparator" # ;
  "38 41 precommand" # sudo
  "43 44 single-hyphen-option" # -i
  "46 47 command" # ls
)
