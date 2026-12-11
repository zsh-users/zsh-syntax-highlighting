# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'exec >/dev/null;'

expected_region_highlight=(
  '1 4 precommand' # exec
  '6 6 redirection' # >
  '7 15 path' # /dev/null
  '16 16 commandseparator' # ;
)
