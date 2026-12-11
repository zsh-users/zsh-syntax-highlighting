# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'time ls; nocorrect ls'
alias time=':' nocorrect=':'

expected_region_highlight=(
  '1 4 alias' # time
  '6 7 default' # ls
  '8 8 commandseparator' # ;
  '10 18 alias' # nocorrect
  '20 21 default' # ls
)
