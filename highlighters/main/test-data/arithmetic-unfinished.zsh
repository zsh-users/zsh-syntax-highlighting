# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': $(( 1729 )'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 12 default' # $(( 1729 )
  '3 12 arithmetic-expansion' # $(( 1729 )
)

if [[ ${(z):-'$('} == '$( ' ]]; then # ignore zsh 5.0.8 bug
  expected_region_highlight[2]='3 13 default' # $(( 1729 )
fi
