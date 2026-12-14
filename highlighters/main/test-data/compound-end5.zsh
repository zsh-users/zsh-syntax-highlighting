# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if :; then [[ -n x ]] fi'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 4 builtin' # :
  '5 5 commandseparator' # ;
  '7 10 reserved-word' # then
  '12 13 reserved-word' # [[
  '15 16 single-hyphen-option' # -n
  '18 18 default' # x
  '20 21 reserved-word' # ]]
  '23 24 reserved-word' # fi
)
