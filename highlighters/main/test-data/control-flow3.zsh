# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='repeat 42; ls; pwd'

expected_region_highlight+=(
  "1 6 reserved-word" # repeat
  "8 9 default" # 42
  "10 10 commandseparator" # ;
  "12 13 command" # ls
  "14 14 commandseparator" # ;
  "16 18 builtin" # pwd
)
