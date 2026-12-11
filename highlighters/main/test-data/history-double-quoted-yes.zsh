# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='echo "foo !bar"'

expected_region_highlight=(
  '1 4 builtin' # echo
  '6 15 default' # "foo !bar"
  '6 15 double-quoted-argument' # "foo !bar"
  '11 11 history-expansion' # !
)
