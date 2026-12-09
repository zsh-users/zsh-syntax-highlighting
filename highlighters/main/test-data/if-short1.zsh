# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if [[ x ]] echo yes; echo no'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 5 reserved-word' # [[
  '7 7 default' # x
  '9 10 reserved-word' # ]]
  '12 15 builtin' # echo
  '17 19 default' # yes
  '20 20 commandseparator' # ;
  '22 25 builtin' # echo
  '27 28 default' # no
)
