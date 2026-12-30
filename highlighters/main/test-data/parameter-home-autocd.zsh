# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt autocd
local plain_home="$HOME"

[[ -d "$HOME" && -x "$HOME" ]] || skip_test='home is not an accessible directory'
BUFFER='$HOME; ${HOME}; $plain_home'

expected_region_highlight=(
  '1 5 autodirectory' # $HOME
  '6 6 commandseparator' # ;
  '8 14 autodirectory' # ${HOME}
  '15 15 commandseparator' # ;
  '17 27 autodirectory' # $plain_home
)
