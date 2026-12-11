# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch exists
mkdir blacklisted
ZSH_HIGHLIGHT_DIRS_BLACKLIST=($PWD/blacklisted)
BUFFER='< nosuchfile cat; < exists cat; < blacklisted/x cat'

expected_region_highlight=(
  '1 1 redirection' # <
  '3 12 unknown-token "issue #645"' # nosuchfile
  '14 16 command' # cat
  '17 17 commandseparator' # ;
  '19 19 redirection' # <
  '21 26 path' # exists
  '28 30 command' # cat
  '31 31 commandseparator' # ;
  '33 33 redirection' # <
  '35 47 default' # blacklisted/x
  '49 51 command' # cat
)
