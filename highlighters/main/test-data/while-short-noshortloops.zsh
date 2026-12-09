# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsetopt shortloops

BUFFER=$'while (( x )) echo yes'

expected_region_highlight=(
  '1 5 reserved-word' # while
  '7 8 reserved-word' # ((
  '12 13 reserved-word' # ))
  '15 18 unknown-token' # echo
  '20 22 default' # yes
)
