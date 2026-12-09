# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': ( ) x( ) *(.) $( : ) "( )"'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 5 unknown-token' # ( )
  '7 10 unknown-token' # x( )
  '12 15 default' # *(.)
  '12 12 globbing' # *
  '17 22 default' # $( : )
  '17 22 command-substitution-unquoted' # $( : )
  '17 18 command-substitution-delimiter-unquoted' # $(
  '20 20 builtin' # :
  '22 22 command-substitution-delimiter-unquoted' # )
  '24 28 default' # "( )"
  '24 28 double-quoted-argument' # "( )"
)
