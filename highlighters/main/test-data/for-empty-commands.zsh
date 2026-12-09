# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for x in a b; ; do echo; done'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # x
  '7 8 default' # in
  '10 10 default' # a
  '12 12 default' # b
  '13 13 commandseparator' # ;
  '15 15 commandseparator' # ;
  '17 18 reserved-word' # do
  '20 23 builtin' # echo
  '24 24 commandseparator' # ;
  '26 29 reserved-word' # done
)
