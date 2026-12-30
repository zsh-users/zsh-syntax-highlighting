# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# The user's $MATCH stays as it is.  Setting it would be an error here.
typeset -r MATCH=
BUFFER=$'cat <<EOF\nhello\nEOF'
unsorted=1

expected_region_highlight=(
  '1 3 command'                    # cat
  '5 6 redirection'                # <<
  '7 9 default'                    # EOF
  '10 10 commandseparator'         # newline
  '11 15 here-document'            # hello
  '16 16 commandseparator'         # newline
  '17 19 here-document-delimiter'  # EOF
)
