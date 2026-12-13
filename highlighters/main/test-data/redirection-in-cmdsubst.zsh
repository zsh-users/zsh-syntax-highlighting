# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': $(<foo)'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 9 default' # $(<foo)
  '3 9 command-substitution-unquoted' # $(<foo)
  '3 4 command-substitution-delimiter-unquoted' # $(
  '5 5 redirection' # <
  '6 8 unknown-token' # foo
  '9 9 command-substitution-delimiter-unquoted' # )
)
