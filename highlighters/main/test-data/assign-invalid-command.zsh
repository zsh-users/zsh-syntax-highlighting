# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'x=y nosuchcommand'

expected_region_highlight=(
  '1 3 assign' # x=y
  '3 3 default' # y
  '5 17 unknown-token' # nosuchcommand
)
