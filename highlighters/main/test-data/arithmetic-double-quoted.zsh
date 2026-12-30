# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'fmt=\'#16\'; base=16; old=ff\nprint $(( [$fmt] "$base#$old" + 1 ))'

expected_region_highlight=(
  '1 9 assign' # fmt=\'#16\'
  '5 9 default' # \'#16\'
  '5 9 single-quoted-argument' # \'#16\'
  '10 10 commandseparator' # ;
  '12 18 assign' # base=16
  '17 18 default' # 16
  '19 19 commandseparator' # ;
  '21 26 assign' # old=ff
  '25 26 default' # ff
  '27 27 commandseparator' # \n
  '28 32 builtin' # print
  '34 63 default' # $(( [$fmt] "$base#$old" + 1 ))
  '34 63 arithmetic-expansion' # $(( [$fmt] "$base#$old" + 1 ))
  '45 56 double-quoted-argument' # "$base#$old"
  '46 50 dollar-double-quoted-argument' # $base
  '52 55 dollar-double-quoted-argument' # $old
)
