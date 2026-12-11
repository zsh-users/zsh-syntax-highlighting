# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'<$foo cat cat'

expected_region_highlight=(
  '1 1 redirection' # <
  '2 5 default' # $foo
  '7 9 command' # cat
  '11 13 default' # cat
)
