# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch foo
chmod -x foo
BUFFER=$'./foo; ./foo'

expected_region_highlight=(
  '1 5 unknown-token' # ./foo (in middle)
  '6 6 commandseparator' # ;
  '8 12 unknown-token' # ./foo (at end)
)
