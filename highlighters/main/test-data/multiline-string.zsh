# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

PREBUFFER=$'echo "foo1\n'
BUFFER='foo2" ./'

expected_region_highlight=(
  "1 5 default" # 'foo2"'
  "1 5 double-quoted-argument" # 'foo2"'
  "7 8 path" # './'
)
