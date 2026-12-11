# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

local x=/usr/bin/env
local y=sudo
local -a z; z=(zsh -f)
sudo(){}

BUFFER='$x "argument"; $y; $z'

expected_region_highlight=(
  "1 2 command" # $x
  "4 13 default" # "argument"
  "4 13 double-quoted-argument" # "argument"
  "14 14 commandseparator" # ;
  "16 17 precommand" # $y (sudo)
  "18 18 unknown-token" # ;
  "20 21 command" # $z - 'zsh' being the command
)
