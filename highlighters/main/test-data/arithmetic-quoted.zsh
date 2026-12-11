# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': "$(( 1 + 1 ))"'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 16 default' # "$(( 1 + 1 ))"
  '3 16 double-quoted-argument' # "$(( 1 + 1 ))"
  '4 15 arithmetic-expansion' # $(( 1 + 1 ))
)
