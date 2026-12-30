# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'while (( 0 )) { : } :'

expected_region_highlight=(
  '1 5 reserved-word' # while
  '7 8 reserved-word' # ((
  '12 13 reserved-word' # ))
  '15 15 reserved-word' # {
  '17 17 builtin' # :
  '19 19 reserved-word' # }
  '21 21 unknown-token' # :
)
