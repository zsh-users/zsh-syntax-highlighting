# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# See also param-precommand-option-argument3.zsh
alias sudo_u='sudo -u'
sudo(){}

BUFFER='sudo_u phy1729 ls foo'

expected_region_highlight=(
  '1 6 alias' # sudo_u
  '8 14 default' # phy1729
  '16 17 command' # ls
  '19 21 default' # foo
)
