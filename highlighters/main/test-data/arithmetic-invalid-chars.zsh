# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': $(( 0 * 1\'\'000 ))'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 19 default' # $(( 0 * 1\'\'000 ))
  '3 19 arithmetic-expansion' # $(( 0 * 1\'\'000 ))
  '12 12 unknown-token' # \'
  '13 13 unknown-token' # \'
)
