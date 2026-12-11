# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

doas(){}
BUFFER=$'doas -nu phy1729 ls'

expected_region_highlight=(
  '1 4 precommand' # doas
  '6 8 single-hyphen-option' # -nu
  '10 16 default' # phy1729
  '18 19 command' # ls
)
