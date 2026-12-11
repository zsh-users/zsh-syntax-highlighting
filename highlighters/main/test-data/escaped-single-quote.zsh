# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': \'foo\'\\\'\'bar\'' # <<<: 'foo'\''bar'>>>

expected_region_highlight=(
  '1 1 builtin' # :
  '3 14 default' # 'foo'\''bar'
  '3 7 single-quoted-argument' # 'foo'
  '10 14 single-quoted-argument' # 'bar'
)
