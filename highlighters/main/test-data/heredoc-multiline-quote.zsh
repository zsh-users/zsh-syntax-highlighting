# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'echo "first\n<<NOT_A_HEREDOC\nlast"\necho ok'

expected_region_highlight=(
  '1 4 builtin'                  # echo
  '6 33 default'                 # containing argument
  '6 33 double-quoted-argument'  # multiline string
  '34 34 commandseparator'       # newline
  '35 38 builtin'                # echo
  '40 41 default'                # ok
)
