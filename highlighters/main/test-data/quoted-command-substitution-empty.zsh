# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='echo "foo$( '

expected_region_highlight=(
  '1 4 builtin' # echo
  '6 12 default' # "foo$(
  '6 9 double-quoted-argument-unclosed' # "foo
  '10 12 command-substitution-quoted' # $(
  '10 11 command-substitution-delimiter-quoted' # $(
)

if [[ ${(z):-'$('} == '$( ' ]]; then # ignore zsh 5.0.8 bug
  expected_region_highlight[2]='6 13 default' # "foo$(
  expected_region_highlight[4]='10 13 command-substitution-quoted' # $(
fi
