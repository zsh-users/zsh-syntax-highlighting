# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'select x in a b; do break; done'

expected_region_highlight=(
  '1 6 reserved-word' # select
  '8 8 default' # x
  '10 11 default' # in
  '13 13 default' # a
  '15 15 default' # b
  '16 16 commandseparator' # ;
  '18 19 reserved-word' # do
  '21 25 builtin' # break
  '26 26 commandseparator' # ;
  '28 31 reserved-word' # done
)
