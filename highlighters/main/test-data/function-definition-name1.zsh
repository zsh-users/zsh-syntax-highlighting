# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'widget_${name}() { :; }\n"${p}_x"() { echo }\n$(echo foo)_x() { echo }\n\'foo\'() { echo }\nx=1 () { : }'

expected_region_highlight=(
  '1 14 default' # widget_${name}
  '15 16 reserved-word' # ()
  '18 18 reserved-word' # {
  '20 20 builtin' # :
  '21 21 commandseparator' # ;
  '23 23 reserved-word' # }
  '24 24 commandseparator' # \n
  '25 32 default' # "${p}_x"
  '25 32 double-quoted-argument' # "${p}_x"
  '26 29 dollar-double-quoted-argument' # ${p}
  '33 34 reserved-word' # ()
  '36 36 reserved-word' # {
  '38 41 builtin' # echo
  '43 43 reserved-word' # }
  '44 44 commandseparator' # \n
  '45 57 default' # $(echo foo)_x
  '45 55 command-substitution-unquoted' # $(echo foo)
  '45 46 command-substitution-delimiter-unquoted' # $(
  '47 50 builtin' # echo
  '52 54 default' # foo
  '55 55 command-substitution-delimiter-unquoted' # )
  '58 59 reserved-word' # ()
  '61 61 reserved-word' # {
  '63 66 builtin' # echo
  '68 68 reserved-word' # }
  '69 69 commandseparator' # \n
  '70 74 default' # \'foo\'
  '70 74 single-quoted-argument' # \'foo\'
  '75 76 reserved-word' # ()
  '78 78 reserved-word' # {
  '80 83 builtin' # echo
  '85 85 reserved-word' # }
  '86 86 commandseparator' # \n
  '87 89 assign' # x=1
  '89 89 default' # 1
  '91 92 reserved-word' # ()
  '94 94 unknown-token' # {
  '96 96 builtin' # :
  '98 98 reserved-word' # }
)
