# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsetopt multios

BUFFER=$'cat < *'

expected_region_highlight=(
  '1 3 command' # cat
  '5 5 redirection' # <
  '7 7 default' # * - not globbing
)
