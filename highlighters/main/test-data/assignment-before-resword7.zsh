# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# 'local' is a reserved word in zsh 5.1 and newer.
local local_style=builtin
(( $reswords[(Ie)local] )) && local_style=reserved-word

BUFFER=$'x=1 nocorrect ls; y=2 local z'

expected_region_highlight=(
  '1 3 assign' # x=1
  '3 3 default' # 1
  '5 13 reserved-word' # nocorrect
  '15 16 command' # ls
  '17 17 commandseparator' # ;
  '19 21 assign' # y=2
  '21 21 default' # 2
  "23 27 $local_style" # local
  '29 29 default' # z
)
