# Copyright © 2012 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='for n in *; do echo $n; end'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # n
  '7 8 default' # in
  '10 10 default' # *
  '10 10 globbing' # *
  '11 11 commandseparator' # ;
  '13 14 reserved-word' # do
  '16 19 builtin' # echo
  '21 22 default' # $n
  '23 23 commandseparator' # ;
  '25 27 unknown-token' # end
)
