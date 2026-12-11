# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': $(( $(echo 2) + 2 ))'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 22 default' # $(( $(echo 2) + 2 ))
  '3 22 arithmetic-expansion' # $(( $(echo 2) + 2 ))
  '7 15 command-substitution-quoted' # $(echo 2)
  '7 8 command-substitution-delimiter-quoted' # $(
  '9 12 builtin' # echo
  '14 14 default' # 2
  '15 15 command-substitution-delimiter' # )
)
