# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'x=$(\n  cat <<EOF\nhello\nEOF\n)\necho done'
unsorted=1

expected_region_highlight=(
  '1 28 assign'                                     # x=$(...)
  '3 4 command-substitution-delimiter-unquoted'     # $(
  '3 28 command-substitution-unquoted'              # $(...)
  '3 28 default'                                    # $(...)
  '5 5 commandseparator'                            # newline
  '8 10 command'                                    # cat
  '12 13 redirection'                               # <<
  '14 16 default'                                   # EOF
  '17 17 commandseparator'                          # newline
  '18 22 here-document'                             # hello
  '23 23 commandseparator'                          # newline
  '24 26 here-document-delimiter'                   # EOF
  '27 27 commandseparator'                          # newline
  '28 28 command-substitution-delimiter-unquoted'   # )
  '29 29 commandseparator'                          # newline
  '30 33 builtin'                                   # echo
  '35 38 default'                                   # done
)
