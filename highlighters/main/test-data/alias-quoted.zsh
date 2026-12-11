# Copyright © YYYY zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias a=: ls='ls -l'
BUFFER='"a" foo; \ls'

expected_region_highlight=(
  '1 3 unknown-token' # "a"
  '5 7 default' # foo
  '8 8 commandseparator' # ;
  '10 12 command' # \ls
)
