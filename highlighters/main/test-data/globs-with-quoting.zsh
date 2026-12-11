# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': "foo"*\'bar\'?"baz?"<17-29>"qu*ux"'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 34 default' # "foo"*'bar'?"baz?"<17-29>"qu*ux"
  '3 7 double-quoted-argument' # "foo"
  '8 8 globbing' # *
  '9 13 single-quoted-argument' # 'bar'
  '14 14 globbing' # ?
  '15 20 double-quoted-argument' # "baz?"
  '21 27 globbing' # <17-29>
  '28 34 double-quoted-argument' # "qu*ux"
)
