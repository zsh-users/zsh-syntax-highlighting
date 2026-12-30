# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for i\n\nin a b\ndo echo $i; done; select j\nin c; do break; done'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # i
  '6 6 commandseparator' # \n
  '7 7 commandseparator' # \n
  '8 9 default' # in
  '11 11 default' # a
  '13 13 default' # b
  '14 14 commandseparator' # \n
  '15 16 reserved-word' # do
  '18 21 builtin' # echo
  '23 24 default' # $i
  '25 25 commandseparator' # ;
  '27 30 reserved-word' # done
  '31 31 commandseparator' # ;
  '33 38 reserved-word' # select
  '40 40 default' # j
  '41 41 commandseparator' # \n
  '42 43 default' # in
  '45 45 default' # c
  '46 46 commandseparator' # ;
  '48 49 reserved-word' # do
  '51 55 builtin' # break
  '56 56 commandseparator' # ;
  '58 61 reserved-word' # done
)
