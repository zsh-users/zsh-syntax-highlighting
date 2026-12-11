# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='ls >(wc) | nl'

expected_region_highlight=(
  "1 2 command" # ls
  "4 8 default" # >(wc)
  "4 8 process-substitution" # >(wc)
  "4 5 process-substitution-delimiter" # >(
  "6 7 command" # wc
  "8 8 process-substitution-delimiter" # )
  "10 10 commandseparator" # |
  "12 13 command" # nl
)
