# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# The ';' here is no newline.
BUFFER=$'cat <<EOF; \\\necho done\nhello\nEOF'
unsorted=1

expected_region_highlight=(
  '1 3 command'                    # cat
  '5 6 redirection'                # <<
  '7 9 default'                    # EOF
  '10 10 commandseparator'         # ;
  '14 17 builtin'                  # echo
  '19 22 default'                  # done
  '23 23 commandseparator'         # newline
  '24 28 here-document'            # hello
  '29 29 commandseparator'         # newline
  '30 32 here-document-delimiter'  # EOF
)
