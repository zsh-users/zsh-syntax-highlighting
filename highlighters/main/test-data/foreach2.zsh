# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'foreach c (a b) { echo $c }; end'

expected_region_highlight=(
  '1 7 reserved-word' # foreach
  '9 9 default' # c
  '11 11 reserved-word' # (
  '12 12 default' # a
  '14 14 default' # b
  '15 15 reserved-word' # )
  '17 17 reserved-word' # {
  '19 22 builtin' # echo
  '24 25 default' # $c
  '27 27 reserved-word' # }
  '28 28 commandseparator' # ;
  '30 32 unknown-token' # end
)
