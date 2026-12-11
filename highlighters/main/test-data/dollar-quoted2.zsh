# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=": \$'foo\xbar\udeadbeef\uzzzz'"

expected_region_highlight=(
  "1 1 builtin" # :
  "3 29 default" # $'foo\xbar\udeadbeef\uzzzz'
  "3 29 dollar-quoted-argument" # $'foo\xbar\udeadbeef\uzzzz'
  "8 11 back-dollar-quoted-argument" # \xba
  "13 18 back-dollar-quoted-argument" # \dead
  "23 24 unknown-token" # \u
)
