# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': --user="phy1729"'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 18 double-hyphen-option' # --user="phy1729"
  '10 18 double-quoted-argument' # "phy1729"
)
