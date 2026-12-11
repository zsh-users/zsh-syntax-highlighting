# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias sudo_b='sudo -b'
alias sudo_b_u='sudo_b -u'
sudo(){}

BUFFER='sudo_b_u phy1729 echo foo'

expected_region_highlight=(
  '1 8 alias' # sudo_b_u
  '10 16 default' # phy1729
  '18 21 command "issue #540"' # echo (not builtin)
  '23 25 default' # foo
)
