# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': "foo"$(())"bar"'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 17 default' # "foo"$(())"bar"
  '3 7 double-quoted-argument' # "foo"
  '8 12 arithmetic-expansion' # $(())
  '13 17 double-quoted-argument' # "bar"
)
