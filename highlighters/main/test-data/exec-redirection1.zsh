# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='exec {foo}>&/tmp ls'

expected_region_highlight=(
  "1 4 precommand" # exec
  "6 10 named-fd" # {foo}
  "11 12 redirection" # >&
  "13 16 path" # /tmp
  "18 19 command" # ls
)
