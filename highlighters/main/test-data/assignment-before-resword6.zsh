# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if true; then x=1 fi'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 7 builtin' # true
  '8 8 commandseparator' # ;
  '10 13 reserved-word' # then
  '15 17 assign' # x=1
  '17 17 default' # 1
  '19 20 reserved-word' # fi
)
