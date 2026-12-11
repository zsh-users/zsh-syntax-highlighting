# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

local y='x=$(ls)'

BUFFER=$'$y'

expected_region_highlight=(
  # Used to trigger a "BUG" message on stderr - issues #670 and #674
  '1 2 unknown-token' # $y (not an assignment)
)
