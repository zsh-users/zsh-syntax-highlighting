# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'[ a == b ]'

expected_region_highlight=(
  '1 1 builtin' # [
  '3 3 default' # a
  '5 6 unknown-token' # ==
  '8 8 default' # b
  '10 10 builtin' # ]
)
