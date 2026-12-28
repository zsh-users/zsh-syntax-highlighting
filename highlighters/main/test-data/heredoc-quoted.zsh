# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'cat <<\'EOF\'\nhello $USER\nEOF'
unsorted=1

expected_region_highlight=(
  '1 3 command'                           # cat
  '5 6 redirection'                       # <<
  '7 11 default'                          # containing argument
  '7 11 single-quoted-argument'            # 'EOF'
  '13 23 here-document-quoted'             # hello $USER
  '25 27 here-document-delimiter'          # EOF
  '12 12 commandseparator'                 # newline
  '24 24 commandseparator'                 # newline
)
