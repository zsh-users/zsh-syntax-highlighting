# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'f() { : } :'

expected_region_highlight=(
  '1 1 default' # f
  '2 3 reserved-word' # ()
  '5 5 reserved-word' # {
  '7 7 builtin' # :
  '9 9 reserved-word' # }
  '11 11 unknown-token' # :
)
