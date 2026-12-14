# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt interactivecomments

BUFFER=$'for i (a # c\n b) echo $i; { : } always # c\n{ : }'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # i
  '7 7 reserved-word' # (
  '8 8 default' # a
  '10 12 comment' # # c
  '13 13 commandseparator' # \n
  '15 15 default' # b
  '16 16 reserved-word' # )
  '18 21 builtin' # echo
  '23 24 default' # $i
  '25 25 commandseparator' # ;
  '27 27 reserved-word' # {
  '29 29 builtin' # :
  '31 31 reserved-word' # }
  '33 38 reserved-word' # always
  '40 42 comment' # # c
  '43 43 commandseparator' # \n
  '44 44 reserved-word' # {
  '46 46 builtin' # :
  '48 48 reserved-word' # }
)
