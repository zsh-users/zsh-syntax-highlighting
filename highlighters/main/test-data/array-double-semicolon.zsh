# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'a=(x;;y)'

expected_region_highlight=(
  '1 3 assign' # a=(
  '3 3 reserved-word' # (
  '4 4 default' # x
  '5 6 unknown-token' # ;;
  '7 7 default' # y
  '8 8 assign' # )
  '8 8 reserved-word' # )
)
