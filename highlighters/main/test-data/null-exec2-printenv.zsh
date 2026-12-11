# Copyright © 2021 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'env | grep $needle'

expected_region_highlight=(
  '1 3 precommand' # env
  '5 5 commandseparator' # |
  '7 10 command' # grep
  '12 18 default' # $needle
)
