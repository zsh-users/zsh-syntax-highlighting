# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# 'local' is a reserved word in zsh 5.1 and newer.
local local_style=builtin
(( $reswords[(Ie)local] )) && local_style=reserved-word

BUFFER=$'local c=(p;q) d=(e) f'

expected_region_highlight=(
  "1 5 $local_style" # local
  '7 10 assign' # c=(p
  '9 9 reserved-word' # (
  '10 10 default' # p
  '11 11 unknown-token' # ;
  '12 12 default' # q
  '13 13 assign' # )
  '13 13 reserved-word' # )
  '15 19 default' # d=(e)
  '21 21 default' # f
)
