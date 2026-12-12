# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'function f{ : }'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 11 default' # f{
  '13 13 default' # :
  '15 15 unknown-token' # }
)
