# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'{ echo a } always echo b'

expected_region_highlight=(
  '1 1 reserved-word' # {
  '3 6 builtin' # echo
  '8 8 default' # a
  '10 10 reserved-word' # }
  '12 17 reserved-word' # always
  '19 22 unknown-token' # echo
  '24 24 default' # b
)
