# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='hello --world'

expected_region_highlight=(
  "1 5 unknown-token" # hello
  "7 13 double-hyphen-option" # --world
)
