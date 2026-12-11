# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

HOME="."
BUFFER='ls \~'

expected_region_highlight=(
  "1 2 command" # ls
  "4 5 default"    # \~
)
