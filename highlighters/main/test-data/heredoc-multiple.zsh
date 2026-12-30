# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'diff <<LEFT <<-RIGHT\none\nLEFT\n\ttwo\n\tRIGHT'
unsorted=1

expected_region_highlight=(
  '1 4 command'                    # diff
  '6 7 redirection'                # <<
  '8 11 default'                   # LEFT
  '13 15 redirection'              # <<-
  '16 20 default'                  # RIGHT
  '22 24 here-document'            # one
  '26 29 here-document-delimiter'  # LEFT
  '31 34 here-document'            # <tab>two
  '36 41 here-document-delimiter'  # <tab>RIGHT
  '21 21 commandseparator'         # newline
  '25 25 commandseparator'         # newline
  '30 30 commandseparator'         # newline
  '35 35 commandseparator'         # newline
)
