# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'cat <<EOF \\\n  | sed s/x/y/\nhello\nEOF'
unsorted=1

expected_region_highlight=(
  '1 3 command'                    # cat
  '5 6 redirection'                # <<
  '7 9 default'                    # EOF
  '15 15 commandseparator'         # pipe
  '17 19 command'                  # sed
  '21 26 default'                  # s/x/y/
  '27 27 commandseparator'         # newline
  '28 32 here-document'            # hello
  '33 33 commandseparator'         # newline
  '34 36 here-document-delimiter'  # EOF
)
