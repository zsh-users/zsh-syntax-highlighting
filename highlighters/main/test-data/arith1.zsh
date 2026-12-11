# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': $(( 6 * 9 ))'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 14 default' # $(( 6 * 9 ))
  '3 14 arithmetic-expansion' # $(( 6 * 9 ))
)
