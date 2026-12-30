# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for x (a) (echo $x; :) | cat'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # x
  '7 7 reserved-word' # (
  '8 8 default' # a
  '9 9 reserved-word' # )
  '11 11 reserved-word' # (
  '12 15 builtin' # echo
  '17 18 default' # $x
  '19 19 commandseparator' # ;
  '21 21 builtin' # :
  '22 22 reserved-word' # )
  '24 24 commandseparator' # |
  '26 28 command' # cat
)
