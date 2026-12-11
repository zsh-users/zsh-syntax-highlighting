# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'\! ls | \! ls'

expected_region_highlight=(
  '1 1 reserved-word' # \!
  '3 4 command' # ls
  '6 6 commandseparator' # |
  '8 8 unknown-token' # \!
  '10 11 command' # ls
)
