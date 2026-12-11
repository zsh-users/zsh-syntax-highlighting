# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# See getoutput() and getoutputfile() in zsh's C source code.

BUFFER=$': $(<*)'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 7 default' # $(<*)
  '3 7 command-substitution-unquoted' # $(<*)
  '3 4 command-substitution-delimiter-unquoted' # $(
  '5 5 redirection' # <
  '6 6 default' # * - not globbing!
  '7 7 command-substitution-delimiter-unquoted' # )
)
