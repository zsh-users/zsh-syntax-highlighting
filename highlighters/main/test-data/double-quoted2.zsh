# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Similar to dollar-quoted3.zsh
# This test checks that the 'r' gets highlighted correctly.  Do not append to the BUFFER.
BUFFER=': "foo$bar'

expected_region_highlight=(
  "1 1 builtin" # :
  "3 10 default" # "foo$bar
  "3 10 double-quoted-argument-unclosed" # "foo$bar
  "7 10 dollar-double-quoted-argument" # $bar
)
