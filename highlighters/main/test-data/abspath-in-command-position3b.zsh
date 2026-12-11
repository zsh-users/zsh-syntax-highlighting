# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt autocd
BUFFER=$'/bin; /bin'

expected_region_highlight=(
  '1 4 autodirectory' # /bin (in middle)
  '5 5 commandseparator' # ;
  '7 10 autodirectory' # /bin (at end)
)
