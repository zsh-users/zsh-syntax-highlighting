# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias x=command
BUFFER='x ls'

expected_region_highlight=(
  "1 1 alias" # x
  "3 4 command" # ls
)
