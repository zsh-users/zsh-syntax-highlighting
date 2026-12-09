# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if [[ $x == 1 ]] {\n  echo one\n} elif [[ $x == 2 ]] {\n  echo two\n} else {\n  echo other\n}'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 8 default' # $x
  '10 11 default' # ==
  '13 13 default' # 1
  '15 16 reserved-word' # ]]
  '18 18 reserved-word' # {
  '19 19 commandseparator' # \n
  '22 25 builtin' # echo
  '27 29 default' # one
  '30 30 commandseparator' # \n
  '31 31 reserved-word' # }
  '33 36 reserved-word' # elif
  '38 39 reserved-word' # [[
  '41 42 default' # $x
  '44 45 default' # ==
  '47 47 default' # 2
  '49 50 reserved-word' # ]]
  '52 52 reserved-word' # {
  '53 53 commandseparator' # \n
  '56 59 builtin' # echo
  '61 63 default' # two
  '64 64 commandseparator' # \n
  '65 65 reserved-word' # }
  '67 70 reserved-word' # else
  '72 72 reserved-word' # {
  '73 73 commandseparator' # \n
  '76 79 builtin' # echo
  '81 85 default' # other
  '86 86 commandseparator' # \n
  '87 87 reserved-word' # }
)
