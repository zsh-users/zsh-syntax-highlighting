# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'function f { : } :'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 10 default' # f
  '12 12 reserved-word' # {
  '14 14 builtin' # :
  '16 16 reserved-word' # }
  '18 18 unknown-token' # :
)
