# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'function () { : } a'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 11 reserved-word' # ()
  '13 13 reserved-word' # {
  '15 15 builtin' # :
  '17 17 reserved-word' # }
  '19 19 default' # a
)
