# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'/bin; /bin'

expected_region_highlight=(
  '1 4 unknown-token' # /bin (in middle)
  '5 5 commandseparator' # ;
  '7 10 path_prefix' # /bin (at end)
)
