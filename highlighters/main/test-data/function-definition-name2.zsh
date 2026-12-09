# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt nomultifuncdef

BUFFER=$'f () { : }'

expected_region_highlight=(
  '1 1 default' # f
  '3 4 reserved-word' # ()
  '6 6 reserved-word' # {
  '8 8 builtin' # :
  '10 10 reserved-word' # }
)
