# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Similar to double-quoted2.zsh
# This test checks that the '1' gets highlighted correctly.  Do not append to the BUFFER.
BUFFER=": \$'\xa1"

expected_region_highlight=(
  "1 1 builtin" # :
  "3 8 default" # $'\xa1
  "3 8 dollar-quoted-argument-unclosed" # $'\xa1
  "5 8 back-dollar-quoted-argument" # \xa1
)
