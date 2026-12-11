# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='command -v ls'

expected_region_highlight=(
  "1 7 precommand" # command
  "9 10 single-hyphen-option" # -v
  "12 13 command" # ls
)
