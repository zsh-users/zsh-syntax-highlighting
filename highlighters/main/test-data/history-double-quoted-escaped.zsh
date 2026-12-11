# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='echo "Hello\!"'

expected_region_highlight=(
  '1 4 builtin' # echo
  '6 14 default' # "Hello\!"
  '6 14 double-quoted-argument' # "Hello\!"
  '12 13 back-double-quoted-argument' # \!
)
