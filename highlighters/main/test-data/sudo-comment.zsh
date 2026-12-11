# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

sudo(){}

setopt interactive_comments
BUFFER='sudo -u # comment'

expected_region_highlight=(
  "1 4 precommand" # sudo
  "6 7 single-hyphen-option" # -u
  "9 17 unknown-token" # "# comment" - error because argument missed
)
