# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

sudo(){}

BUFFER='sudo >/tmp -u otheruser ls'

expected_region_highlight=(
  "1 4 precommand" # sudo
  "6 6 redirection" # >
  "7 10 path" # /tmp
  "12 13 single-hyphen-option" # -u
  "15 23 default" # otheruser
  "25 26 command" # ls
)
