# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'echo \\ \'foo\' ; ls'

expected_region_highlight=(
  '1 4 builtin' # echo
  '6 12 default' # \ \'foo\'
  '8 12 single-quoted-argument' # 'foo'
  '14 14 commandseparator' # ;
  '16 17 command' # ls
)
