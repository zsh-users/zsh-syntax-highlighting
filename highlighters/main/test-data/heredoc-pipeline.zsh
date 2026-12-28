# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'cat <<EOF |\n  sed s/x/y/\nhello\nEOF'
unsorted=1

expected_region_highlight=(
  '1 3 command'                    # cat
  '5 6 redirection'                # <<
  '7 9 default'                    # EOF
  '11 11 commandseparator'         # pipe
  '12 12 commandseparator'         # newline
  '15 17 command'                  # sed
  '19 24 default'                  # s/x/y/
  '25 25 commandseparator'         # newline
  '26 30 here-document'            # hello
  '31 31 commandseparator'         # newline
  '32 34 here-document-delimiter'  # EOF
)
