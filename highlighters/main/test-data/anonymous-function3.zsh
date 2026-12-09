# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'() [[ -n $1 ]] x; () (( $1 )) y; () ( : ) z'

expected_region_highlight=(
  '1 2 reserved-word' # ()
  '4 5 reserved-word' # [[
  '7 8 single-hyphen-option' # -n
  '10 11 default' # $1
  '13 14 reserved-word' # ]]
  '16 16 default' # x
  '17 17 commandseparator' # ;
  '19 20 reserved-word' # ()
  '22 23 reserved-word' # ((
  '28 29 reserved-word' # ))
  '31 31 default' # y
  '32 32 commandseparator' # ;
  '34 35 reserved-word' # ()
  '37 37 reserved-word' # (
  '39 39 builtin' # :
  '41 41 reserved-word' # )
  '43 43 default' # z
)
