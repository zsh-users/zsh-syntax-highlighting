# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'function f { (echo) }; function g { {:} }'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 10 default' # f
  '12 12 reserved-word' # {
  '14 14 reserved-word' # (
  '15 18 builtin' # echo
  '19 19 reserved-word' # )
  '21 21 reserved-word' # }
  '22 22 commandseparator' # ;
  '24 31 reserved-word' # function
  '33 33 default' # g
  '35 35 reserved-word' # {
  '37 37 reserved-word' # {
  '38 38 builtin' # :
  '39 39 reserved-word' # }
  '41 41 reserved-word' # }
)
