# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='(A=(hello world))'

expected_region_highlight=(
  "1 1 reserved-word" # (
  "2 4 assign" # A=(
  "4 4 reserved-word" # (
  "5 9 default" # hello
  "11 15 default" # world
  "16 16 assign" # )
  "16 16 reserved-word" # )
  "17 17 reserved-word" # )
)
