# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='(ls&)'

expected_region_highlight=(
  '1 1 reserved-word' # (
  '2 3 command' # ls
  '4 4 commandseparator' # &
  '5 5 reserved-word' # )
)
