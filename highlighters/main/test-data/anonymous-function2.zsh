# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'() { : } a > /dev/null b'

expected_region_highlight=(
  '1 2 reserved-word' # ()
  '4 4 reserved-word' # {
  '6 6 builtin' # :
  '8 8 reserved-word' # }
  '10 10 default' # a
  '12 12 redirection' # >
  '14 22 path' # /dev/null
  '24 24 default' # b
)
