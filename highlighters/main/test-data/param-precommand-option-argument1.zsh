# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# See also alias-precommand-option-argument1.zsh
local -a sudo_u; sudo_u=(sudo -u)
sudo(){}

BUFFER='$sudo_u phy1729 echo foo'

expected_region_highlight=(
  '1 7 precommand' # $sudo_u
  '9 15 default' # phy1729
  '18 20 command "issue #540"' # echo (not builtin)
  '22 24 default' # foo
)
