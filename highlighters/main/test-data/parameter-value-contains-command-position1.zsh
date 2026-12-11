# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

local foobar='x=$(ls)'

BUFFER=$'$foobar'

expected_region_highlight=(
  # Used to highlight the "ba" as 'command' because the 'ls' showed through; issues #670 and #674
  '1 7 unknown-token' # $foobar (not an assignment)
)
