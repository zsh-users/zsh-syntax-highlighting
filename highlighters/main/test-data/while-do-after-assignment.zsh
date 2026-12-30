# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'while x=1 do :; done; x=1 do :'

expected_region_highlight=(
  '1 5 reserved-word' # while
  '7 9 assign' # x=1
  '9 9 default' # 1
  '11 12 reserved-word' # do
  '14 14 builtin' # :
  '15 15 commandseparator' # ;
  '17 20 reserved-word' # done
  '21 21 commandseparator' # ;
  '23 25 assign' # x=1
  '25 25 default' # 1
  '27 28 unknown-token' # do
  '30 30 builtin' # :
)
