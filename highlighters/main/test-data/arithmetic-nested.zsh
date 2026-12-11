# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': $(( $(( 1 + 2 )) * 3 ))'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 25 default' # $(( $(( 1 + 2 )) * 3 ))
  '3 25 arithmetic-expansion' # $(( $(( 1 + 2 )) * 3 ))
  '7 18 arithmetic-expansion' # $(( 1 + 2 ))
)
