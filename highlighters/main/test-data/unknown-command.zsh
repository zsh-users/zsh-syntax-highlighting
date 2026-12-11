# Copyright © 2010-2011 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='azertyuiop'

expected_region_highlight=(
  "1  10  unknown-token" # azertyuiop
)
