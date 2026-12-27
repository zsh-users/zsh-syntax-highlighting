# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

if [[ $OSTYPE == msys ]]; then
  skip_test='Cannot chmod +x in msys2'
else
  unsetopt AUTO_CD
  path=( /usr/bin /bin )
  touch command-not-on-path
  chmod +x command-not-on-path

  BUFFER='command-not-on-path ; ./command-not-on-path '

  expected_region_highlight=(
    '1 19 unknown-token' # command-not-on-path
    '21 21 commandseparator' # ;
    '23 43 command' # ./command-not-on-path
  )
fi
