# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt shwordsplit
local EDITOR='ed -s'

ed() { command ed "$@" }

BUFFER=$'$EDITOR'

expected_region_highlight=(
  '1 7 function' # $EDITOR
)
