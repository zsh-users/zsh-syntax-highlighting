# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# See also param-precommand-option-argument1.zsh
alias sudo_u='sudo -u'
sudo(){}

BUFFER='sudo_u phy1729 echo foo'

expected_region_highlight=(
  '1 6 alias' # sudo_u
  '8 14 default' # phy1729
  '17 19 command "issue #540"' # echo (not builtin)
  '21 23 default' # foo
)
