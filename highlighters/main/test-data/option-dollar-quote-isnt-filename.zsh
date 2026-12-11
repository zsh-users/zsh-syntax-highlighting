# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': -$\'n\''

touch ./-n

expected_region_highlight=(
  '1 1 builtin' # :
  '3 7 single-hyphen-option' # -$'n'
  '4 7 dollar-quoted-argument' # $'n'
)
