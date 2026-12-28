# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'cat <<EOF\nhello $USER\nEOF\necho done'
unsorted=1

expected_region_highlight=(
  '1 3 command'                    # cat
  '5 6 redirection'                # <<
  '7 9 default'                    # EOF
  '11 21 here-document'            # hello $USER
  '23 25 here-document-delimiter'  # EOF
  '10 10 commandseparator'         # newline
  '22 22 commandseparator'         # newline
  '26 26 commandseparator'         # newline
  '27 30 builtin'                  # echo
  '32 35 default'                  # done
)
