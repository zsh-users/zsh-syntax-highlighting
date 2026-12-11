# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for i in \\\n; do done'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 5 default' # i
  '7 8 default' # in
  '12 12 commandseparator' # ;
  '14 15 reserved-word' # do
  '17 20 reserved-word' # done
)
