# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'time ls; nocorrect ls'

expected_region_highlight=(
  '1 4 reserved-word' # time
  '6 7 command' # ls
  '8 8 commandseparator' # ;
  '10 18 reserved-word' # nocorrect
  '20 21 command' # ls
)
