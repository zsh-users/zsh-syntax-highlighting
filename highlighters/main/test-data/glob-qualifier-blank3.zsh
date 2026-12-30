# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'noglob : ( )'

expected_region_highlight=(
  '1 6 precommand' # noglob
  '8 8 builtin' # :
  '10 12 default' # ( )
)
