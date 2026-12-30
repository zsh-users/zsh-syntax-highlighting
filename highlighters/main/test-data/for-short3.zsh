# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for x (a b); do echo $x; done'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # x
  '7 7 reserved-word' # (
  '8 8 default' # a
  '10 10 default' # b
  '11 11 reserved-word' # )
  '12 12 commandseparator' # ;
  '14 15 reserved-word' # do
  '17 20 builtin' # echo
  '22 23 default' # $x
  '24 24 commandseparator' # ;
  '26 29 reserved-word' # done
)
