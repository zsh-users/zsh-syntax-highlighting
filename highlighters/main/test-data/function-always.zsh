# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'f() { : } always { : }; function g { : } always { : }'

expected_region_highlight=(
  '1 1 default' # f
  '2 3 reserved-word' # ()
  '5 5 reserved-word' # {
  '7 7 builtin' # :
  '9 9 reserved-word' # }
  '11 16 unknown-token' # always
  '18 18 default' # {
  '20 20 default' # :
  '22 22 unknown-token' # }
  '23 23 commandseparator' # ;
  '25 32 reserved-word' # function
  '34 34 default' # g
  '36 36 reserved-word' # {
  '38 38 builtin' # :
  '40 40 reserved-word' # }
  '42 47 unknown-token' # always
  '49 49 default' # {
  '51 51 default' # :
  '53 53 unknown-token' # }
)
