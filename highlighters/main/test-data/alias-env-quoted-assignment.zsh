# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Issue #743
sudo(){}
alias psudo='sudo env "PATH=$PATH"'
BUFFER='psudo ls'

expected_region_highlight=(
  '1 5 alias' # psudo
  '7 8 command' # ls
)
