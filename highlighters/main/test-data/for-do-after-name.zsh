# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for x do echo; done'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # x
  '7 8 reserved-word' # do
  '10 13 builtin' # echo
  '14 14 commandseparator' # ;
  '16 19 reserved-word' # done
)
