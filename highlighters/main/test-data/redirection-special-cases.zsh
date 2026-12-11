# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# See xpandredir() in the zsh source.

BUFFER=$'cat <&p; exec {myfd}>&-'

expected_region_highlight=(
  '1 3 command' # cat
  '5 6 redirection' # <&
  '7 7 redirection' # p
  '8 8 commandseparator' # ;
  '10 13 precommand' # exec
  '15 20 named-fd' # {myfd}
  '21 22 redirection' # >&
  '23 23 redirection' # -
)
