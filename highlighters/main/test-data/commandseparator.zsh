# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=':; pwd &! ls'

expected_region_highlight=(
  "1 1 builtin" # :
  "2 2 commandseparator" # ;
  "4 6 builtin" # pwd
  "8 9 commandseparator" # &!
  "11 12 command" # ls
)
