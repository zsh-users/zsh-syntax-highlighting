# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=': !!= "!!="'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 4 history-expansion "issue #713"' # !!
  '7 11 default' # "!!="
  '7 11 double-quoted-argument' # "!!="
  '8 9 history-expansion "issue #713' # !!
)
