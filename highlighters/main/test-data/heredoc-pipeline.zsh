# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# The body starts on the next line, also after a trailing '|'.
BUFFER=$'cat <<EOF |\nhello\nEOF\n  sed s/x/y/'
unsorted=1

expected_region_highlight=(
  '1 3 command'                    # cat
  '5 6 redirection'                # <<
  '7 9 default'                    # EOF
  '11 11 commandseparator'         # pipe
  '12 12 commandseparator'         # newline
  '13 17 here-document'            # hello
  '18 18 commandseparator'         # newline
  '19 21 here-document-delimiter'  # EOF
  '22 22 commandseparator'         # newline
  '25 27 command'                  # sed
  '29 34 default'                  # s/x/y/
)
