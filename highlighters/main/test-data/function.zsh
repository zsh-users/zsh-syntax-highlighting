# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

cd() {
  builtin cd "$@"
}
ls() {
  command ls "$@"
}
BUFFER='cd;ls'

expected_region_highlight=(
  "1 2 function" # cd
  "3 3 commandseparator" # ;
  "4 5 function" # ls
)
