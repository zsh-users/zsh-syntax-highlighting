# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Issue #743: env accepts quoted assignments, but the shell itself doesn't.
BUFFER=$'env -u HOME A=b "B=x y" \'C=z\' ls; "B=x" ls'

expected_region_highlight=(
  '1 3 precommand' # env
  '5 6 single-hyphen-option' # -u
  '8 11 default' # HOME
  '13 15 assign' # A=b
  '15 15 default' # b
  '17 23 default' # "B=x y"
  '17 23 double-quoted-argument' # "B=x y"
  '25 29 default' # 'C=z'
  '25 29 single-quoted-argument' # 'C=z'
  '31 32 command' # ls
  '33 33 commandseparator' # ;
  '35 39 unknown-token' # "B=x"
  '41 42 default' # ls
)
