# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'function { echo "$1" } > /dev/null a'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 10 reserved-word' # {
  '12 15 builtin' # echo
  '17 20 default' # "$1"
  '17 20 double-quoted-argument' # "$1"
  '18 19 dollar-double-quoted-argument' # $1
  '22 22 reserved-word' # }
  '24 24 redirection' # >
  '26 34 path' # /dev/null
  '36 36 unknown-token' # a
)
