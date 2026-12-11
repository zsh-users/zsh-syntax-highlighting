# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

hash sudo='false'
BUFFER='sudo --askpass ls'

expected_region_highlight=(
  '1 4 precommand' # sudo
  '6 14 double-hyphen-option' # --askpass
  '16 17 command' # ls (we don't know whether --askpass takes an argument)
)
