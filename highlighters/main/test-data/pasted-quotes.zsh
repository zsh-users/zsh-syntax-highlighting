# Copyright © 2013 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': \'foo\'bar"baz"'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 15 default' # \'foo\'bar"baz"
  '3 7 single-quoted-argument' # \'foo\'
  '11 15 double-quoted-argument' # "baz"
)
