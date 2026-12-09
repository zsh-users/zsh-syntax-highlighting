# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'repeat 2 { : } :'

expected_region_highlight=(
  '1 6 reserved-word' # repeat
  '8 8 default' # 2
  '10 10 reserved-word' # {
  '12 12 builtin' # :
  '14 14 reserved-word' # }
  '16 16 unknown-token' # :
)
