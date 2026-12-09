# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'( : ) :; { : } :'

expected_region_highlight=(
  '1 1 reserved-word' # (
  '3 3 builtin' # :
  '5 5 reserved-word' # )
  '7 7 unknown-token' # :
  '8 8 commandseparator' # ;
  '10 10 reserved-word' # {
  '12 12 builtin' # :
  '14 14 reserved-word' # }
  '16 16 unknown-token' # :
)
