# Copyright © 2010-2011 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

mkdir A
touch A/mu
BUFFER='ls A/mu'

expected_region_highlight=(
  "1 2 command" # ls
  "4 7 path"     # A/mu
)
