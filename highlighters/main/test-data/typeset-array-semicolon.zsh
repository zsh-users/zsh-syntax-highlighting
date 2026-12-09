# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# 'local' is a reserved word in zsh 5.1 and newer.
local local_style=builtin
(( $reswords[(Ie)local] )) && local_style=reserved-word

BUFFER=$'a=(x;y z)\nb=(;x;)\nlocal c=(p;q)'

expected_region_highlight=(
  '1 3 assign' # a=(
  '3 3 reserved-word' # (
  '4 4 default' # x
  '5 5 unknown-token' # ;
  '6 6 default' # y
  '8 8 default' # z
  '9 9 assign' # )
  '9 9 reserved-word' # )
  '10 10 commandseparator' # \n
  '11 13 assign' # b=(
  '13 13 reserved-word' # (
  '14 14 unknown-token' # ;
  '15 15 default' # x
  '16 16 unknown-token' # ;
  '17 17 assign' # )
  '17 17 reserved-word' # )
  '18 18 commandseparator' # \n
  "19 23 $local_style" # local
  '25 28 assign' # c=(p
  '27 27 reserved-word' # (
  '28 28 default' # p
  '29 29 unknown-token' # ;
  '30 30 default' # q
  '31 31 assign' # )
  '31 31 reserved-word' # )
)
