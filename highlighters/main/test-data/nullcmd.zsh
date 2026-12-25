# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

local NULLCMD=echo READNULLCMD=f
f() {}

BUFFER='$NULLCMD | ${READNULLCMD}'

expected_region_highlight=(
  '1 8 builtin' # $NULLCMD
  '10 10 commandseparator' # |
  '12 25 function' # ${READNULLCMD}
)
