# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if :; then if :; then :; fi fi'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 4 builtin' # :
  '5 5 commandseparator' # ;
  '7 10 reserved-word' # then
  '12 13 reserved-word' # if
  '15 15 builtin' # :
  '16 16 commandseparator' # ;
  '18 21 reserved-word' # then
  '23 23 builtin' # :
  '24 24 commandseparator' # ;
  '26 27 reserved-word' # fi
  '29 30 unknown-token' # fi
)
