# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

HOME="/nonexistent"
BUFFER='ls ~'

expected_region_highlight=(
  "1 2 command" # ls
  "4 4 default"    # ~
)

