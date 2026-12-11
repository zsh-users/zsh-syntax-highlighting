# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'nice x=y ls'

expected_region_highlight=(
  '1 4 precommand' # nice
  '6 8 unknown-token "issue #641.5"' # x=y
  '10 11 default "issue #641.5 (fallout)"' # ls
)
