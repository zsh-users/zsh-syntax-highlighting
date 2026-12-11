# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

sudo(){}

BUFFER='sudo 2>./. -u otheruser ls'

expected_region_highlight=(
  "1 4 precommand" # sudo
  "6 7 redirection" # 2>
  "8 10 path" # ./. # a 3-character path, for alignment with sudo-redirection2.zsh
  "12 13 single-hyphen-option" # -u
  "15 23 default" # otheruser
  "25 26 command" # ls
)
