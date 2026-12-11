# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# See issue #267 for the magic numbers
BUFFER=$'foo foo\nbar bar'
REGION_ACTIVE=2
CURSOR=4
MARK=12

expected_region_highlight=(
  "1 3 unknown-token" # foo
  "5 7 default" # foo
  "8 8 commandseparator" # \n
  "9 11 unknown-token" # bar
  "13 15 default" # bar
  "1 15 standout" # foo foo\nbar bar
)
