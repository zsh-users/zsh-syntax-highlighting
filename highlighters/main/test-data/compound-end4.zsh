# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'if :; then :; fi :'

expected_region_highlight=(
  '1 2 reserved-word' # if
  '4 4 builtin' # :
  '5 5 commandseparator' # ;
  '7 10 reserved-word' # then
  '12 12 builtin' # :
  '13 13 commandseparator' # ;
  '15 16 reserved-word' # fi
  '18 18 unknown-token' # :
)
