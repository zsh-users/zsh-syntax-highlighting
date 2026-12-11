# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch file
local fn=$PWD/file

BUFFER=$'<$fn cat'

expected_region_highlight=(
  '1 1 redirection' # <
  '2 4 path' # $fn
  '6 8 command' # cat
)
