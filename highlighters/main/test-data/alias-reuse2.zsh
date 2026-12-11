# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias a=: b='a && a'

BUFFER='b && b'

expected_region_highlight=(
  '1 1 alias' # b
  '3 4 commandseparator' # &&
  '6 6 alias' # b
)
