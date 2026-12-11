# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'foo=$(echo bar) :'

expected_region_highlight=(
  '1 15 assign' # foo=$(echo bar)
  '5 15 default' # $(echo bar)
  '5 15 command-substitution-unquoted' # $(echo bar)
  '5 6 command-substitution-delimiter-unquoted' # $(
  '7 10 builtin' # echo
  '12 14 default' # bar
  '15 15 command-substitution-delimiter-unquoted' # )
  '17 17 builtin' # :
)
