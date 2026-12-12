# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'[[ -n x ]] > /dev/null :'

expected_region_highlight=(
  '1 2 reserved-word' # [[
  '4 5 single-hyphen-option' # -n
  '7 7 default' # x
  '9 10 reserved-word' # ]]
  '12 12 redirection' # >
  '14 22 path' # /dev/null
  '24 24 unknown-token' # :
)
