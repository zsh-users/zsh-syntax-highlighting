# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=': "$$ $$foo"'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 12 default' # "$$ $$foo"
  '3 12 double-quoted-argument' # "$$ $$foo"
  '4 5 dollar-double-quoted-argument' # $$
  '7 8 dollar-double-quoted-argument' # $$
)
