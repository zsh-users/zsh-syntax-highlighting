# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'s="foo\'bar"'

expected_region_highlight=(
  '1 11 assign' # s="foo'bar"
  '3 11 default' # "foo'bar"
  '3 11 double-quoted-argument' # "foo'bar"
)
