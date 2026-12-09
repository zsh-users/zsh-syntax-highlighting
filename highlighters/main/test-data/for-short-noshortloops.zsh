# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsetopt shortloops

BUFFER=$'for x (a b) echo $x; for y (c) { echo $y }'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # x
  '7 7 reserved-word' # (
  '8 8 default' # a
  '10 10 default' # b
  '11 11 reserved-word' # )
  '13 16 unknown-token' # echo
  '18 19 default' # $x
  '20 20 commandseparator' # ;
  '22 24 reserved-word' # for
  '26 26 default' # y
  '28 28 reserved-word' # (
  '29 29 default' # c
  '30 30 reserved-word' # )
  '32 32 reserved-word' # {
  '34 37 builtin' # echo
  '39 40 default' # $y
  '42 42 reserved-word' # }
)
