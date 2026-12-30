# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'echo "<<NO" <<YES\nbody\nYES'
unsorted=1

expected_region_highlight=(
  '1 4 builtin'                    # echo
  '6 11 double-quoted-argument'     # "<<NO"
  '6 11 default'                    # containing argument
  '13 14 redirection'              # <<
  '15 17 default'                  # YES
  '19 22 here-document'            # body
  '24 26 here-document-delimiter'  # YES
  '18 18 commandseparator'         # newline
  '23 23 commandseparator'         # newline
)
