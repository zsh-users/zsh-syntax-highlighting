# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

sudo(){}

BUFFER='sudo -ux ls; sudo -x ls'

expected_region_highlight=(
  '1 4 precommand' # sudo
  '6 8 single-hyphen-option' # -ux
  '10 11 command' # ls
  '12 12 commandseparator' # ;
  '14 17 precommand' # sudo
  '19 20 single-hyphen-option' # -x
  '22 23 command' # ls
)
