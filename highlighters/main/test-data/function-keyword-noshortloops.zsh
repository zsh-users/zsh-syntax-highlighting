# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsetopt shortloops

BUFFER=$'function f () echo; g () echo; function h () { echo }'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 10 default' # f
  '12 13 reserved-word' # ()
  '15 18 unknown-token' # echo
  '19 19 commandseparator' # ;
  '21 21 default' # g
  '23 24 reserved-word' # ()
  '26 29 builtin' # echo
  '30 30 commandseparator' # ;
  '32 39 reserved-word' # function
  '41 41 default' # h
  '43 44 reserved-word' # ()
  '46 46 reserved-word' # {
  '48 51 builtin' # echo
  '53 53 reserved-word' # }
)
