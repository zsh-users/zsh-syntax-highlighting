# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=": \$'*' 'foo'"

expected_region_highlight=(
  "1 1 builtin" # :
  "3 6 default" # $'*'
  "3 6 dollar-quoted-argument" # $'*' - not a glob
  "8 12 default" # 'foo'
  "8 12 single-quoted-argument" # 'foo'
)
