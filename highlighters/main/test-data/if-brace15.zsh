# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if [[ a ]] { : } else ;\n{ : }'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 7 default' # a
  '9 10 reserved-word' # ]]
  '12 12 reserved-word' # {
  '14 14 builtin' # :
  '16 16 reserved-word' # }
  '18 21 reserved-word' # else
  '23 23 commandseparator' # ;
  '24 24 commandseparator' # \n
  '25 25 reserved-word' # {
  '27 27 builtin' # :
  '29 29 reserved-word' # }
)
