# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias a=b b=sudo
sudo(){}

BUFFER='a -u phy1729 echo; :'

expected_region_highlight=(
  '1 1 alias' # a
  '3 4 single-hyphen-option' # -u
  '6 12 default' # phy1729
  '14 17 builtin' # echo
  '18 18 commandseparator' # ;
  '20 20 builtin' # :
)
