# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'1="foo"'

expected_region_highlight=(
  '1 7 assign' # 1="foo"
  '3 7 default' # "foo"
  '3 7 double-quoted-argument' # "foo"
)
