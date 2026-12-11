# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=': "$- $# $* $@ $?"'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 18 default' # "$- $# $* $@ $?"
  '3 18 double-quoted-argument' # "$- $# $* $@ $?"
  '4 5 dollar-double-quoted-argument' # $-
  '7 8 dollar-double-quoted-argument' # $#
  '10 11 dollar-double-quoted-argument' # $*
  '13 14 dollar-double-quoted-argument' # $@
  '16 17 dollar-double-quoted-argument' # $?
)
