# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='(A=1)'

expected_region_highlight=(
  "1 1 reserved-word" # (
  "2 4 assign" # A=1
  "4 4 default" # 1
  "5 5 reserved-word" # )
)
