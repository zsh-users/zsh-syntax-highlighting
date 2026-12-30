# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'( () { echo; } a b ); ( () echo )'

expected_region_highlight=(
  '1 1 reserved-word' # (
  '3 4 reserved-word' # ()
  '6 6 reserved-word' # {
  '8 11 builtin' # echo
  '12 12 commandseparator' # ;
  '14 14 reserved-word' # }
  '16 16 default' # a
  '18 18 default' # b
  '20 20 reserved-word' # )
  '21 21 commandseparator' # ;
  '23 23 reserved-word' # (
  '25 26 reserved-word' # ()
  '28 31 builtin' # echo
  '33 33 reserved-word' # )
)
